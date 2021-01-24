From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove stdenv where not needed
Date: Sun, 24 Jan 2021 13:31:22 +0000
Message-ID: <110687.c766348537@nixpkgs.nixlore.dev>
In-Reply-To: <110687@nixpkgs.nixlore.dev>
References: <110687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110687#issuecomment-766348537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `nix-env -qa --json --file .` => should throw no error

Those files are not checked by that. It would require some changes to eval them.

Those are the files that where affected by the stdenv.lib -> lib change and got a fix:

https://github.com/NixOS/nixpkgs/commit/f4d0aad70898c33866efd78cae5be44761d814d8
https://github.com/NixOS/nixpkgs/commit/6de3a588334fd8fe0c0c4f2b42d4091a81758f8c
https://github.com/NixOS/nixpkgs/commit/a1bb960c13a05c95821a5f44a09881f21325a475
https://github.com/NixOS/nixpkgs/commit/2f68b135154a9e21273ebfa5deea4e24f21c81ea
https://github.com/NixOS/nixpkgs/commit/7742f1c67b5f099d1f099d3f6bb0a05c4bad913c
https://github.com/NixOS/nixpkgs/commit/3c02d069321a3a286f1462b6402b1c0f875981ea
https://github.com/NixOS/nixpkgs/commit/b20b9f98b83b342576a72664a4bf35aa5b6366d3
https://github.com/NixOS/nixpkgs/commit/ad2b6d98bfd85700d3e7f699a8d90fe401826c41
https://github.com/NixOS/nixpkgs/commit/601080d7c553881305af1b34ba0c16cbdcea9e42
https://github.com/NixOS/nixpkgs/commit/f3817932c9f8b5f98e9405c9085495bdbf0724dc
https://github.com/NixOS/nixpkgs/commit/5105bf4b2eb842a07856a5230f21fb635cf7bc00

I have no idea how to prevent that.
