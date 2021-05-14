From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamlib: fix darwin
Date: Fri, 14 May 2021 16:28:11 +0000
Message-ID: <122996.c841353288@nixpkgs.nixlore.dev>
In-Reply-To: <122996@nixpkgs.nixlore.dev>
References: <122996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122996#issuecomment-841353288
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122996` at cdb6f154 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr

  3 packages skipped due to time constraints:

- fldigi
- pothos
- sdrangel

  19 packages built successfully:

- cqrlog
- cubicsdr
- direwolf
- gnss-sdr
- gnuradio3_8Packages.osmosdr
- gpredict
- gqrx
- hamlib
- klog
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- qradiolink
- qsstv
- rtl_433
- soapyaudio
- soapysdr-with-plugins
- tlf
- welle-io
- xlog

  5 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hamlib/default.nix:13:3:
```
   |
13 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hamlib/default.nix:13:3:
```
   |
13 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/xlog/default.nix:19:3:
```
   |
19 |   buildInputs = [ glib pkg-config gtk2 hamlib ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/radio/xlog/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hamlib/default.nix:13:3:
```
   |
13 |   buildInputs = [
   |   ^
```
