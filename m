From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine fail to build on macOS
Date: Sat, 11 Feb 2023 11:17:15 +0000
Message-ID: <215799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215799
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
```
$ nix profile install nixpkgs#wine64Packages.stable
error: builder for '/nix/store/v154yglg5d83c8bpvk0h1nbcx0sg76gg-wine64-8.0.drv' failed with exit code 2;
       last 10 log lines:
       > dlls/ntdll/unix/loader.c:2247:10: error: use of undeclared identifier 'pthread_attr_set_qos_class_np'
       >     if (&pthread_attr_set_qos_class_np)
       >          ^
       > dlls/ntdll/unix/loader.c:2248:9: warning: implicit declaration of function 'pthread_attr_set_qos_class_np' is invalid in C99 [-Wimplicit-function-declaration]
       >         pthread_attr_set_qos_class_np( &attr, QOS_CLASS_USER_INTERACTIVE, 0 );
       >         ^
       > 1 warning and 1 error generated.
       > make: *** [Makefile:99281: dlls/ntdll/unix/loader.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > 2 warnings generated.
       For full logs, run 'nix log /nix/store/v154yglg5d83c8bpvk0h1nbcx0sg76gg-wine64-8.0.drv'.
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(yihuang): `"nixos-22.11, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/yihuang/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215799
