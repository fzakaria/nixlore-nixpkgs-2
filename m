From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.elpaPackages,{wisi, ada-mode}: release URLs are dead
Date: Wed, 28 Jul 2021 13:44:45 +0000
Message-ID: <131822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131822
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
nix-build -A emacsPackages.elpaPackages.ada-mode
these derivations will be built:
  /nix/store/gvi60w59pjb9mimdfvqrgzw5phwm82rv-ada-mode-7.1.4.tar.drv
  /nix/store/yp1bsx5s97blz52fi9jf2m7qjdvmnjwa-emacs-ada-mode-7.1.4.drv
building '/nix/store/gvi60w59pjb9mimdfvqrgzw5phwm82rv-ada-mode-7.1.4.tar.drv'...

trying https://elpa.gnu.org/packages/ada-mode-7.1.4.tar
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   275    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download ada-mode-7.1.4.tar from any mirror
builder for '/nix/store/gvi60w59pjb9mimdfvqrgzw5phwm82rv-ada-mode-7.1.4.tar.drv' failed with exit code 1
cannot build derivation '/nix/store/yp1bsx5s97blz52fi9jf2m7qjdvmnjwa-emacs-ada-mode-7.1.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yp1bsx5s97blz52fi9jf2m7qjdvmnjwa-emacs-ada-mode-7.1.4.drv' failed
```
Seems like ELPA is compressing files using `lz` and subsequently moving everything from `$file` to `$file.lz`, since I've seen similar problems elsewhere. The nix-community `emacs-overlay` seems to not suffer from these issues, but running `update-elpa` didn't solve the issues here in `nixpkgs`.

### Notify maintainers

cc @adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131822
