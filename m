From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between multiple packages' LICENSE file
Date: Mon, 18 Sep 2023 20:11:51 +0000
Message-ID: <254265.c1724299364@nixpkgs.nixlore.dev>
In-Reply-To: <254265@nixpkgs.nixlore.dev>
References: <254265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254265#issuecomment-1724299364
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are (at least) 14 other packages suffering from this type of issue:
- dart (couldn't find LICENSE install part)
- flutter (couldn't find LICENSE install part)
- half https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/development/libraries/half/default.nix#L16
- ldc-bootstrap (is this package alive? there are no references for it in top-level and similar) https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/development/compilers/ldc/binary.nix#L32
- quantumminigolf https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/games/quantumminigolf/default.nix#L27
- vassal https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/games/vassal/default.nix#L33
- sgx-sdk https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/os-specific/linux/sgx/sdk/default.nix#L172
- ivsc-firmware https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix#L24
- ipu camera bin https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix#L43
- peertube https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/servers/peertube/default.nix#L127
- libtensorflow-photoprism https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/servers/photoprism/libtensorflow.nix#L79
- blobs.gg https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/servers/akkoma/emoji/blobs_gg.nix#L23
- documentation-highlighter https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/misc/documentation-highlighter/update.sh#L36
- picoloop https://github.com/NixOS/nixpkgs/blob/98c1a15267f06cbc0bcb95f8ffe8327db78cff0c/pkgs/applications/audio/picoloop/default.nix#L41

I'm not planning to fix any of these, since I'd rather not break packages I don't use, anyone feel free to contribute :)
