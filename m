From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ppp: rp-pppoe.so: cannot open shared object file: No such file or directory
Date: Fri, 25 Aug 2023 01:39:33 +0000
Message-ID: <251273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251273
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `rp-pppoe.so` plugin is absent in ppp derivations.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install ppp
2. setup ppp with `plugin rp-pppoe.so`
3. start ppp service

### Expected behavior
rp-pppoe.so should be there

### Screenshots
```log
Aug 25 01:17:18 A pppd[786]: /nix/store/ka8igqizx14krsrdnzn647h4ycnf1a7c-ppp-2.5.0/sbin/pppd: /nix/store/ka8igqizx14krsrdnzn647h4ycnf1a7c-ppp-2.5.0/lib/pppd/2.5.0/rp-pp>
Aug 25 01:17:18 A pppd[786]: /nix/store/ka8igqizx14krsrdnzn647h4ycnf1a7c-ppp-2.5.0/sbin/pppd: Couldn't load plugin rp-pppoe.so
Aug 25 01:17:18 A pppd[786]: /nix/store/ka8igqizx14krsrdnzn647h4ycnf1a7c-ppp-2.5.0/lib/pppd/2.5.0/rp-pppoe.so: cannot open shared object file: No such file or directory
Aug 25 01:17:18 A pppd[786]: Couldn't load plugin rp-pppoe.so
Aug 25 01:17:18 A systemd[1]: ppp@hinet.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 25 01:17:18 A systemd[1]: ppp@hinet.service: Failed with result 'exit-code'.
```
```cmd
# ls /nix/store/ka8igqizx14krsrdnzn647h4ycnf1a7c-ppp-2.5.0/lib/pppd/2.5.0/
minconn.la     openl2tp.la    passprompt.la  passwordfd.la  pppoatm.la     pppoe.la       pppol2tp.la    radattr.la     radius.la      radrealms.la   winbind.la
minconn.so     openl2tp.so    passprompt.so  passwordfd.so  pppoatm.so     pppoe.so       pppol2tp.so    radattr.so     radius.so      radrealms.so   winbind.so
```
### Additional context
Similar issue https://github.com/NixOS/nixpkgs/issues/37926

### Notify maintainers
@pbogdan @peterhoeg @yu-re-ka

### Metadata
```console
# nix-info
system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.17.0, nixpkgs: not found

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251273
