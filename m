From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Thu, 02 Jan 2025 04:54:33 +0000
Message-ID: <117578.c2567285674@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-2567285674
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: I have a way to reproduce the issue with `pamtester`, but I don't have a solution. I'd be glad about any input from people who know more PAM and systemd Voodoo than me :)

Like @DavHau, I also just ran into this issue. I used the [workaround ](https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-808150962) mentioned by @jluttine (which worked a while ago), but that broke for me, too.

Now, I don't know enough about how PAM actually operates on a nitty gritty details level (and/or what changed in either Systemd or the NixOS integration that broke the NGINX-Auth further), and the things I tried to fiddle with didn't work out at all. I have, however, succeeded in adapting @DavHau's test command into something that actually reproduces the problem (i.e. the failure) on my machine. For that, have a look at this script: https://gist.github.com/mfrischknecht/79fbd792109428b580321c4aeb7e6799

In order to directly run the test, make sure that `pamtester` is in `environment.systemPackages` (including it in the command turned out to be way too complicated) and run `sudo ./test.sh run nginx <pam_service> <user>`.

For me, for example, the output looks something like this (obviously, behind `Password:`, I had to type in my password):
```
[manuel@apps:~/source/nginx-pam]$ sudo ./test.sh run nginx nginx_manuel manuel
Running as unit: test-pamtester.service; invocation ID: 1a9e4988f4454a7e915356c57d42f1a1
Press ^] three times within 1s to disconnect TTY.
Password:
pamtester: Authentication failure
Finished with result: exit-code
Main processes terminated with: code=exited, status=1/FAILURE
Service runtime: 3.927s
CPU time consumed: 29ms
Memory peak: 1.9M

Log:
Jan 02 05:42:42 apps systemd[1]: Started /run/current-system/sw/bin/pamtester nginx_manuel manuel authenticate.
Jan 02 05:42:42 apps pamtester[3051719]: pam_succeed_if(nginx_manuel:auth): requirement "user = manuel" was met by user "manuel"
Jan 02 05:42:42 apps pamtester[3051719]: pam_unix(nginx_manuel:auth): username [manuel] obtained
Jan 02 05:42:44 apps pamtester[3051719]: pam_unix(nginx_manuel:auth): authentication failure; logname= uid=60 euid=60 tty= ruser= rhost=  user=manuel
Jan 02 05:42:46 apps systemd[1]: test-pamtester.service: Main process exited, code=exited, status=1/FAILURE
Jan 02 05:42:46 apps systemd[1]: test-pamtester.service: Failed with result 'exit-code'.
```
Switching out the `run` command into `print`, the script simply prints out the underlying `systemd-run` CLI command that simulates the PAM auth attempt using the systemd properties of `nginx.service`.

---

Now, the interesting thing: For me, like for @DavHau, this succeeds:
```
[manuel@apps:~/source/nginx-pam]$ sudo -u nginx pamtester nginx_manuel manuel authenticate
Password:
pamtester: successfully authenticated
```
...while the `systemd-run` version doesn't. Except: If I'm running `./test.sh print`, copy the command, and remove the `--property=User=nginx` argument (i.e. I run the test as `root` instead of the `nginx` user), it works; so I assume the reason really is some restriction imposed by systemd, but I have no idea which one.

---

As for the systemd unit, I tried adding various combinations of the following additional settings, which also didn't help at all:
```
PrivateTmp = lib.mkForce false;
ReadWritePaths = lib.mkForce [ "/tmp" ];

ProtectSystem = lib.mkForce false;
PrivateUsers = lib.mkForce false;
ReadOnlyPaths = lib.mkForce [ "/etc/pam.d" "/etc/shadow" ];

CapabilityBoundingSet = lib.mkForce [ "CAP_DAC_READ_SEARCH" /* on top of: */ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
AmbientCapabilities   = lib.mkForce [ "CAP_DAC_READ_SEARCH" /* on top of: */ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
```
Edit: And no, I obviously don't think that any of these are a good idea, but I had hoped that they allow me to get a coarse idea of what's wrong. I.e. if `CAP_DAC_*` worked, I'd assume the problem is file permission related.
