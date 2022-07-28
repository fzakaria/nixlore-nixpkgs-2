From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.34 -> 6.1.36
Date: Thu, 28 Jul 2022 15:07:59 +0000
Message-ID: <183280.c1198283002@nixpkgs.nixlore.dev>
In-Reply-To: <183280@nixpkgs.nixlore.dev>
References: <183280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183280#issuecomment-1198283002
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86-64
- [x] executables tested on x86-64
- [ ] all depending packages build

More

- All vm tests (including the unfree extension pack test) pass with current default kernel 5.15.  To be sure, I also tested with 5.18 (see comment below regarding guest additions) as well as with older kernels:

  Test                    |  4.9  |  4.14  |  4.19  | 5.4 | 5.10 | 5.15 | 5.18
  ------------------------|:-----:|:------:|:------:|:---:|:----:|:----:|:----:
  `net-hostonlyif`        | FAIL  |  FAIL  |  FAIL  | OK  |  OK  |  OK  |  OK
  `systemd-detect-virt`   | FAIL  |  FAIL  |  FAIL  | OK  |  OK  |  OK  |  OK
  `host-usb-permissions`  |  OK   |   OK   |   OK   | OK  |  OK  |  OK  |  OK
  `headless`              | FAIL  |  FAIL  |  FAIL  | OK  |  OK  |  OK  |  OK
  `simple-cli`            | FAIL  |  FAIL  |  FAIL  | OK  |  OK  |  OK  |  OK
  `simple-gui`            | FAIL  |  FAIL  |  FAIL  | OK  |  OK  |  OK  |  OK
  `enable-extension-pack` | FAIL  |  FAIL  |  FAIL  | OK  |  OK  |  OK  |  OK

  These failures aren't a regression, as the matrix is the same with the old virtualbox 6.1.34 version (up to the 5.18 column).

  Those failures happend inside the guest's initrd, so VirtualBox itself should even work on older kernels.

- Tested virtualbox on real hardware (only with kernel 5.15) to verify that the bug from https://github.com/NixOS/nixpkgs/issues/179210 didn't return.  Luckily, it didn't!

- Note: I prepared the very same commit (up the the proposed changed regarding guest additions below).  The tests documented above have been performed based on an older version of the nixos-unstable branch: 5a0e0d73b944157328d54c4ded1cf2f0146a86a5.

##### Possible improvements

- The commit could fix https://github.com/NixOS/nixpkgs/issues/182985 , but this requires the following additional change:

  ```diff
  diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
  index 538ebfa78cf..75684cb3b99 100644
  --- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
  +++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
  @@ -148,6 +148,6 @@ in stdenv.mkDerivation rec {
       license = "GPL";
       maintainers = [ lib.maintainers.sander ];
       platforms = [ "i686-linux" "x86_64-linux" ];
  -    broken = kernel.kernelAtLeast (if stdenv.hostPlatform.is32bit then "5.10" else "5.17");
  +    broken = stdenv.hostPlatform.is32bit && (kernel.kernelAtLeast "5.10");
     };
   }
  ```

  I suggest adding this change to the commit.  Besides that, I consider this commit ready for merging.

##### Comments

Notifying maintainers: @svanderburg , @cdepillabout (extension pack)
