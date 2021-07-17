From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Sat, 17 Jul 2021 18:53:38 +0000
Message-ID: <130469.c881943787@nixpkgs.nixlore.dev>
In-Reply-To: <130469@nixpkgs.nixlore.dev>
References: <130469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130469#issuecomment-881943787
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130469` at 82cc1ef6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr

  2 packages skipped due to time constraints:

- pothos
- sdrangel

  16 packages built successfully:

- cubicsdr
- dump1090
- gnss-sdr
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- gqrx
- libbladeRF
- maude
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- soapybladerf
- soapysdr-with-plugins
- welle-io
- wishbone-tool

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libbladeRF/default.nix:64:5:
```
   |
64 |     license = licenses.lgpl21;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/maude/default.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/maude/default.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/maude/default.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 130469` at 82cc1ef6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr

  1 package failed to build:

- dump1090 <https://gist.github.com/9720d2f84d7f7eb7acc36e4a3c7ff07b>

  2 packages skipped due to time constraints:

- gqrx
- sdrangel

  14 packages built successfully:

- cubicsdr
- gnss-sdr
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- libbladeRF
- maude
- pothos
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- soapybladerf
- soapysdr-with-plugins
- wishbone-tool

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
