From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: allow inclusion of `nixpkgs` as `path:/.../`
Date: Mon, 12 Oct 2020 22:10:58 +0000
Message-ID: <100363.rc503559565@nixpkgs.nixlore.dev>
In-Reply-To: <100363.rc503547355@nixpkgs.nixlore.dev>
References: <100363@nixpkgs.nixlore.dev> <100363.rc503547355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100363#discussion_r503559565
X-GitHub-Login: Ma27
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

Not sure though. I needed a moment to mentally parse this, so at least to me it seems as `dirty` is more obvious :)
