From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea cannot use Postfix sendmail
Date: Wed, 11 Nov 2020 13:43:49 +0000
Message-ID: <103446.c725430599@nixpkgs.nixlore.dev>
In-Reply-To: <103446@nixpkgs.nixlore.dev>
References: <103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103446#issuecomment-725430599
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very short reproducer for my hypothesis is this:
```console
$ systemd-run -p PrivateDevices=true -p User=nobody -p Group=nobody /bin/sh -c 'echo "Subject: Hello" | /run/wrappers/bin/sendmail -f no-reply@localhost -i root@localhost'
```
Here is the log:
```
-- Logs begin at Wed 2020-11-11 13:36:02 UTC, end at Wed 2020-11-11 13:42:41 UTC. --
Nov 11 13:40:49 nixos systemd[1]: Started /bin/sh -c echo "Subject: Hello" | /run/wrappers/bin/sendmail -f no-reply@localhost -i root@localhost.
Nov 11 13:40:49 nixos sh[1250]: sendmail: /nix/store/v6l2sacryfr88yqq0pq7sia8wfgm9q31-wrapper.c:204: main: Assertion `!(st.st_mode & S_ISGID) || (st.st_gid == getegid())' failed.
Nov 11 13:40:50 nixos sh[1248]: /bin/sh: line 1:  1249 Done                    echo "Subject: Hello"
Nov 11 13:40:50 nixos sh[1248]:       1250 Aborted                 (core dumped) | /run/wrappers/bin/sendmail -f no-reply@localhost -i root@localhost
Nov 11 13:40:50 nixos systemd[1]: run-r9d3bc4db8e3a482390d4f10f49eb822b.service: Main process exited, code=exited, status=134/n/a
Nov 11 13:40:50 nixos systemd[1]: run-r9d3bc4db8e3a482390d4f10f49eb822b.service: Failed with result 'exit-code'.
```
Very related:
- https://www.mail-archive.com/search?l=postfix-users@postfix.org&q=subject:%22systemd%5C%2FNoNewPrivileges+%5C%2B+postdrop%22&o=newest&f=1
- https://github.com/systemd/systemd/issues/12476
