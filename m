From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 17:37:15 +0000
Message-ID: <256590.rc1340479350@nixpkgs.nixlore.dev>
In-Reply-To: <256590.r1649207815@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.r1649207815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340479350
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -93,8 +93,6 @@ rec {
>    # Best effort static binaries. Will still be linked to libSystem,
>    # but more portable than Nix store binaries.
>    makeStaticDarwin = stdenv: stdenv.override (old: {
> -    # extraBuildInputs are dropped in cross.nix, but darwin still needs them

Ah, this explains the CF buildInput additions, I guess.
