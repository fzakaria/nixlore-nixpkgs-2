From: "ddellacosta" <ddellacosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VCV Rack 1.1.6 install broken because of a failed dependency download
Date: Mon, 14 Sep 2020 20:55:14 +0000
Message-ID: <98003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98003
X-GitHub-Login: ddellacosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I cannot install VCV Rack because a dependency fails to download.

**To Reproduce**
Steps to reproduce the behavior:
1.. Attempt to install VCV Rack 1.1.6. How I did it:
```
nix-env -iA nixpkgs-unstable.vcv-rack
```

**Expected behavior**
I expected to be able to install VCV Rack with no issues.

**Actual Behavior**
```
$ nix-env -iA nixpkgs-unstable.vcv-rack
installing 'VCV-Rack-1.1.6'
these derivations will be built:
  /nix/store/6dbvf8hrmy28593dm968pfslbv4d8qwk-source.drv
  /nix/store/apjlrh76jjqcv86sgpczbhhdg75gbm32-source.drv
  /nix/store/fzlcsnbqnqy9ha1mgyjqsbccm4sf1a01-source.drv
  /nix/store/nkkk48qr2p9k4f531qhxngmb82ja81wl-source.drv
  /nix/store/nvzr3vn12m8wlgzsm8jkgk2qghsf5kwr-source.drv
  /nix/store/fg9i73hlrrrn04hkfd5g2nmvgxj8f50i-VCV-Rack-1.1.6.drv
building '/nix/store/6dbvf8hrmy28593dm968pfslbv4d8qwk-source.drv'...
building '/nix/store/apjlrh76jjqcv86sgpczbhhdg75gbm32-source.drv'...
building '/nix/store/fzlcsnbqnqy9ha1mgyjqsbccm4sf1a01-source.drv'...
building '/nix/store/nkkk48qr2p9k4f531qhxngmb82ja81wl-source.drv'...
building '/nix/store/nvzr3vn12m8wlgzsm8jkgk2qghsf5kwr-source.drv'...

trying https://github.com/AndrewBelt/oui-blendish/archive/79ec59e6bc7201017fc13a20c6e33380adca1660.tar.gz

trying https://github.com/memononen/nanosvg/archive/25241c5a8f8451d41ab1b02ab2d865b01600d949.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://github.com/VCVRack/Rack/archive/v1.1.6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://github.com/memononen/nanovg/archive/1f9c8864fc556a1be4d4bf1d6bfe20cde25734b4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   161  100   161    0     0   1437      0 --:--:-- --:--:-- --:--:--  1437

trying https://bitbucket.org/jpommier/pffft/get/29e4f76ac53bef048938754f32231d7836401f79.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   159  100   159    0     0    888      0 --:--:-- --:--:-- --:--:--   888
100   162  100   162    0     0    767      0 --:--:-- --:--:-- --:--:--   767
100   120  100   120    0     0    827      0 --:--:-- --:--:-- --:--:--   827
100   158  100   158    0     0   1144      0 --:--:-- --:--:-- --:--:--  1144
100  288k    0  288k    0     0   503k      0 --:--:-- --:--:-- --:--:-- 1598k
unpacking source archive /build/25241c5a8f8451d41ab1b02ab2d865b01600d949.tar.gz
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
builder for '/nix/store/nvzr3vn12m8wlgzsm8jkgk2qghsf5kwr-source.drv' failed with exit code 1
cannot build derivation '/nix/store/fg9i73hlrrrn04hkfd5g2nmvgxj8f50i-VCV-Rack-1.1.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fg9i73hlrrrn04hkfd5g2nmvgxj8f50i-VCV-Rack-1.1.6.drv' failed
$
```


**Additional context**
Looks like there is no .tar.gz file in the pffft repo: https://bitbucket.org/jpommier/pffft/downloads/?tab=downloads

...and, [fetchFromBitbucket](https://github.com/NixOS/nixpkgs/blob/da27632fd211d37476a1baf4291ef5e1738a0f6a/pkgs/applications/audio/vcv-rack/default.nix#L17) tries only .tar.gz files apparently: https://github.com/NixOS/nixpkgs/blob/9d60354faee3ec42fccd724fa795ac2f64bef82d/pkgs/build-support/fetchbitbucket/default.nix#L7

That being the case I'm not actually sure that this is where this should be fixed (?)--but I figured I'd at least mention it in case you have a workaround, and so others are aware.

**Notify maintainers**
@Moredread @nathyong 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 19.09.2520.289466dd6a1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2520.289466dd6a1"`
 - channels(dd): `"nixpkgs-unstable-20.09pre240426.f9567594d5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Let me know if I can provide any more information!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98003
