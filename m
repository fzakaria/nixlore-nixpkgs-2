From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 3.4.3 -> 3.4.4
Date: Fri, 12 Mar 2021 03:45:47 +0000
Message-ID: <116018.c797214653@nixpkgs.nixlore.dev>
In-Reply-To: <116018@nixpkgs.nixlore.dev>
References: <116018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116018#issuecomment-797214653
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116018` at ed2281f2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- compactor <https://gist.github.com/f2bd3abe13d29776661fe2a5d7853e44>
- haka <https://gist.github.com/134c8cab021888a918cb128098ef5db2>
- ostinato <https://gist.github.com/6a9f9a9b0bff1f7f58d15f846b4f7db6>
- python38Packages.pyshark <https://gist.github.com/b8edd8e03c08790b1e586b2ddb9ad797>
- python39Packages.pyshark <https://gist.github.com/07dee4280220014fc9f31d29598e2bdf>
- termshark <https://gist.github.com/770286189d541e7460915b32f66e7127>
- wifite2 <https://gist.github.com/a0d8cf0b6dad0fdfb3adf1b6fbe8d15e>
- wireshark <https://gist.github.com/020c00c235e7469118764f0ce9648edd> (wireshark-qt)
- wireshark-cli <https://gist.github.com/68ff3075234dee7d9156522793317522>

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/sniffers/wireshark/default.nix:40:3:
```
   |
40 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sniffers/wireshark/default.nix:99:5:
```
   |
99 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/sniffers/wireshark/default.nix:3:33:
```
  |
3 | , libssh, nghttp2, zlib, cmake, fetchpatch, makeWrapper
  |                                 ^
```
--------

Result of `nixpkgs-review pr 116018` at ed2281f2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- compactor <https://gist.github.com/af48a8f4e2e62849a89e7eb6b71558f6>
- ostinato <https://gist.github.com/f899fe72720b333b6bc3fef6838dbe02>
- python38Packages.pyshark <https://gist.github.com/f126dd52a1fa863d0baa0173fb270b1f>
- python39Packages.pyshark <https://gist.github.com/3c468ecb2dee369639ed85db38385405>
- termshark <https://gist.github.com/e975069be44d00a350a5d29c22507252>
- wifite2 <https://gist.github.com/fa09295f69d3d04cb14b4b8bee9ab9cb>
- wireshark <https://gist.github.com/71cc5e067295bad6bd626b8e318a5ddc> (wireshark-qt)
- wireshark-cli <https://gist.github.com/1a6bed3d40e21aca868a544ebfeeea75>

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/sniffers/wireshark/default.nix:40:3:
```
   |
40 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sniffers/wireshark/default.nix:99:5:
```
   |
99 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/sniffers/wireshark/default.nix:3:33:
```
  |
3 | , libssh, nghttp2, zlib, cmake, fetchpatch, makeWrapper
  |                                 ^
```
