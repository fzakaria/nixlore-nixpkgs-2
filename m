From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Fri, 16 Apr 2021 08:58:40 +0000
Message-ID: <118655.c821030610@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-821030610
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried, and this time it has worked, so no, it doesn't happen reliably.

And yes, I've just observed an nscd crash:
```
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal systemd[1]: Started Name Service Cache Daemon.
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal sudo[23379]: pam_unix(sudo:session): session closed for user root
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal sshd[23376]: Close session: user ext_foo_gmail_com from my.ip.addr.ess port 43564 id 0
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal sshd[23376]: Starting session: command for ext_foo_gmail_com from my.ip.addr.ess port 43564 id 0
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal kernel: nscd[23405]: segfault at 0 ip 00007fd031662751 sp 00007fd013bfc0d8 error 4 in libc-2.32.so[7fd03152f000+144000]
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal kernel: Code: 84 00 00 00 00 00 0f 1f 00 31 c0 c5 f8 77 c3 66 2e 0f 1f 84 00 00 00 00 00 89 f9 48 89 fa c5 f9 ef c0 83 e1 3f 83 f9 20 77 1f <c5> fd 74 0f c5 fd d7 c1 85 c0 0f 85 df 00 00 00 48 83 c7 20 83 e1
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal systemd[1]: Started Process Core Dump (PID 23411/UID 0).
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal systemd-coredump[23412]: [🡕] Process 23393 (nscd) of user 64015 dumped core.
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal systemd[1]: systemd-coredump@74-23411-0.service: Succeeded.
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal systemd[1]: nscd.service: Main process exited, code=killed, status=11/SEGV
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal systemd[1]: nscd.service: Failed with result 'signal'.
Apr 16 08:48:17 wireguard-gateway.c.my-project-185616.internal systemd[1]: nscd.service: Consumed 81ms CPU time, received 5.4K IP traffic, sent 1.8K IP traffic.
```
This crash seems to happen on every operation, including e.g. `nix copy --to`.
