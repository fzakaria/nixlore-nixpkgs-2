From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 15 Jun 2023 06:09:49 +0000
Message-ID: <232576.c1592425606@nixpkgs.nixlore.dev>
In-Reply-To: <232576@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#issuecomment-1592425606
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs another suggestion might be to move the tarball hosting repo to `nix-community`.

Or have somebody run a streaming HTTP GET tarball-to-narball converter and point `./pkgs/build-support/fetchurl/boot.nix` at that.

```bash
curl -o stage0-posix.nar \
  http://nixos.org/tar2nar/https://github.com/oriansj/stage0-posix/archive/3189b5f325b7ef8b88e3edec7c1cde4fce73c76c.tar
```
