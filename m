From: "mhhf" <mhhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmind package broken
Date: Wed, 29 Jun 2022 19:23:05 +0000
Message-ID: <179610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179610
X-GitHub-Login: mhhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
xmind can't be installed because the [srcIcon url](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/xmind/default.nix#L14) is not available anymore. 

### Steps To Reproduce
`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p xmind`

### Expected behavior
correctly sets up xmind


### Notify maintainers
@michalrus 

### Console output

```console
NIXPKGS_ALLOW_UNFREE=1 nix-shell -p xmind
these 3 derivations will be built:
  /nix/store/9fy45y7k5s7v9b3f1zkavd0q45cw73ng-xmind.png?h=xmind.drv
  /nix/store/cm2rl3mrrydm1k5iasjpg1xmaqscf2m6-source.drv
  /nix/store/a06nrxj3zvn87ank8d4gpfm3pqxj5cjn-xmind-8-update8.drv
building '/nix/store/cm2rl3mrrydm1k5iasjpg1xmaqscf2m6-source.drv'...
building '/nix/store/9fy45y7k5s7v9b3f1zkavd0q45cw73ng-xmind.png?h=xmind.drv'...

trying https://xmind.net/xmind/downloads/xmind-8-update8-linux.zip

trying https://aur.archlinux.org/cgit/aur.git/plain/xmind.png?h=xmind
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download xmind.png?h=xmind from any mirror
error: builder for '/nix/store/9fy45y7k5s7v9b3f1zkavd0q45cw73ng-xmind.png?h=xmind.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://aur.archlinux.org/cgit/aur.git/plain/xmind.png?h=xmind
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download xmind.png?h=xmind from any mirror
       For full logs, run 'nix log /nix/store/9fy45y7k5s7v9b3f1zkavd0q45cw73ng-xmind.png?h=xmind.drv'.
error: 1 dependencies of derivation '/nix/store/a06nrxj3zvn87ank8d4gpfm3pqxj5cjn-xmind-8-update8.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179610
