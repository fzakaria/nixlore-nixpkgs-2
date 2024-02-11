From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Sun, 11 Feb 2024 16:59:43 +0000
Message-ID: <228346.rc1485629289@nixpkgs.nixlore.dev>
In-Reply-To: <228346.rc1178478449@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev> <228346.rc1178478449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#discussion_r1485629289
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -73,21 +102,94 @@ let
> [...]
> +            extraConfig
> +          ];
> +
> +          # We *NEVER* want to use a Nix store image with a netboot image.
> +          virtualisation.useNixStoreImage = mkForce false;
> +          # We want to use at least the netboot's image Nix store!
> +          virtualisation.mountHostNixStore = mkForce false;
> +          # 2GiB because we are loading from memory the binaries.

Applied in the split PR #288079.
