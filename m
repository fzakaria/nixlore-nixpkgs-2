From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosign
Date: Mon, 27 Feb 2023 14:54:13 +0000
Message-ID: <218621.c1446475000@nixpkgs.nixlore.dev>
In-Reply-To: <218621@nixpkgs.nixlore.dev>
References: <218621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218621#issuecomment-1446475000
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it, you try to use `callPackage ./pkgs/tools/security/cosign/default.nix { }` directly so you are missing the part where we get PCSC:
https://github.com/NixOS/nixpkgs/blob/b0c4b7f933783a9af1664c834b4c732688111b73/pkgs/top-level/all-packages.nix#L3080-L3082

Depending what you are trying to achieve something like `nix-build -A cosign` might be enough.
