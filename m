From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: allow inclusion of `nixpkgs` as `path:/.../`
Date: Mon, 12 Oct 2020 22:26:56 +0000
Message-ID: <100363.rc503564822@nixpkgs.nixlore.dev>
In-Reply-To: <100363.rc503547355@nixpkgs.nixlore.dev>
References: <100363@nixpkgs.nixlore.dev> <100363.rc503547355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100363#discussion_r503564822
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -45,7 +45,7 @@
>                modules ++ [
>                  {
>                    system.nixos.versionSuffix =
> -                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified)}.${self.shortRev or "dirty"}";
> +                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "dirty")}.${self.shortRev or "dirty"}";

It's just that I don't think `dirty` is the right term here. We use `dirty` for a lack of `shortRev` because, if the git workspace is indeed dirty, Nix won't get/set this attribute. However, if `lastModified` doesn't exist because it's a `path:/.../`, that doesn't necessarily mean it's dirty, does it?

I, personally, would block on the choice of placeholder, whether it be `19691231` or `19700101` or `00000101` or something else.
