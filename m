From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: NixOS `nixpkgs` registry pin as `nixos`
Date: Wed, 26 Oct 2022 20:25:22 +0000
Message-ID: <197424.rc1006154444@nixpkgs.nixlore.dev>
In-Reply-To: <197424.rc1003186991@nixpkgs.nixlore.dev>
References: <197424@nixpkgs.nixlore.dev> <197424.rc1003186991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197424#discussion_r1006154444
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -26,6 +26,7 @@
>                  system.nixos.versionSuffix =
>                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
>                  system.nixos.revision = final.mkIf (self ? rev) self.rev;
> +                nix.registry.nixos.flake = "${self}";

> 1. The closure size of a NixOS raises by the size of nixpkgs, which is not always wanted.

That is true. We might want a toggle, but I didn't do this originally since then we have the same, non-default behavior as before and the user has to going searching for the option, so I figured there isn't much improvement there.

> 2\. Default values should not defined in flake.nix.

Right, but I wanted to only make this the case with flake based configurations, which are the only configs that call this function. Of course, I don't think it would hurt anything for non-flake configs so perhaps we should move this to the module after all.
