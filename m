From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] axoloti.libusb: cleanup, format
Date: Tue, 27 Jul 2021 18:44:18 +0000
Message-ID: <131684.c887745929@nixpkgs.nixlore.dev>
In-Reply-To: <131684@nixpkgs.nixlore.dev>
References: <131684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131684#issuecomment-887745929
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131684` at 9d873ab3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dfu-util-axoloti
- libusb1-axoloti

--------

Result of `nixpkgs-review pr 131684` at 9d873ab3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- axoloti
- dfu-util-axoloti
- libusb1-axoloti

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/axoloti/libusb1.nix:35:5:
```
   |
35 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/axoloti/libusb1.nix:14:3:
```
   |
14 |   buildInputs = [ pkg-config ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/axoloti/libusb1.nix:37:5:
```
   |
37 |     license = licenses.lgpl21;
   |     ^
```
