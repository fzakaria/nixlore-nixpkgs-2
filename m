From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scarab Hollow Knight mod installer
Date: Sat, 05 Mar 2022 15:16:58 +0000
Message-ID: <162865.c1059781585@nixpkgs.nixlore.dev>
In-Reply-To: <162865@nixpkgs.nixlore.dev>
References: <162865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162865#issuecomment-1059781585
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually `--set-interpreter` is not enough, you also need to add  `--set-rpath` with all the runtime dependencies. However, the best approach is to package using `autoPatchelfHook` which takes care of most of this work for you. All this is explained in https://nixos.wiki/wiki/Packaging/Binaries.

You can also try to run it using `steam-run` which often works out of the box for running precompiled binaries in nix.
