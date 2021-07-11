From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hamlib: 3.3 -> 4.2
Date: Sun, 11 Jul 2021 18:19:01 +0000
Message-ID: <129950.c877841651@nixpkgs.nixlore.dev>
In-Reply-To: <129950@nixpkgs.nixlore.dev>
References: <129950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129950#issuecomment-877841651
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129950` at 1b6f1a06 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr

  15 packages failed to build:

- cubicsdr <https://gist.github.com/a97c70ac478cdbf761ea0a0c5e07d45e>
- gnss-sdr <https://gist.github.com/2339c5530a8fb5318395caa5f4059512>
- gnuradio3_8Packages.ais <https://gist.github.com/57a20aa2cd6eb8214c4433688545b584>
- gnuradio3_8Packages.osmosdr <https://gist.github.com/5161558a70ce248c0e1ca6ea2d7433af>
- gqrx <https://gist.github.com/6fb58f304b3e040d98638c0579b7d2a4>
- klog <https://gist.github.com/77a4a18d000fda7f59434ca249dc5664>
- python38Packages.soapysdr-with-plugins <https://gist.github.com/cf04cc02af21320a3f1882895872366c>
- python39Packages.soapysdr-with-plugins <https://gist.github.com/30d5b19defd43b50c6fdc305558e9716>
- qsstv <https://gist.github.com/cb47b9cafe175a56d27190daec1bd7aa>
- rtl_433 <https://gist.github.com/bd750e8240d36114797b900c837d49c8>
- soapyaudio <https://gist.github.com/50ef182da51acec8079aceba5fde311b>
- soapysdr-with-plugins <https://gist.github.com/16fd169e0df13c6af5760acdf6a558e3>
- tlf <https://gist.github.com/502f84b51ed91ea3e862c9366b2bba10>
- welle-io <https://gist.github.com/05ba4e5b99aafdf5cdaa719d1e49dee3>
- xlog <https://gist.github.com/a40303a523b99c4af1c27d49608c597c>

  3 packages skipped due to time constraints:

- pothos
- qradiolink
- sdrangel

  5 packages built successfully:

- cqrlog
- direwolf
- fldigi
- gpredict
- hamlib

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hamlib/default.nix:28:3:
```
   |
28 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hamlib/default.nix:28:3:
```
   |
28 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hamlib/default.nix:28:3:
```
   |
28 |   buildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
