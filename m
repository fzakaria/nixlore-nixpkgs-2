From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volare: init at 1.8.1.0
Date: Wed, 12 Jul 2023 20:19:51 +0000
Message-ID: <242439.rc1261684294@nixpkgs.nixlore.dev>
In-Reply-To: <242439.patch.ebe9ae8ee4b6@nixpkgs.nixlore.dev>
References: <242439@nixpkgs.nixlore.dev> <242439.patch.ebe9ae8ee4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242439#discussion_r1261684294
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/volare/default.nix b/pkgs/applications/window-managers/volare/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    (substituteAll {
> +      src = ../sway/fix-paths.patch;
> +      inherit swaybg;
> +    })
> +  ] ++ lib.optionals (!finalAttrs.isNixOS) [
> +    # References to /nix/store/... will get GC'ed which causes problems when
> +    # copying the default configuration - TODO adapt to volare
> +    #../sway/sway-config-no-nix-store-references.patch

I don't understand this.
