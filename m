From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sat, 04 Jan 2025 09:47:45 +0000
Message-ID: <242084.rc1902957197@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900915594@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900915594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1902957197
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,59 @@ in
> [...]
> +
> +      options = lib.mkOption {
> +         type = lib.types.attrs;
> +         default = {
> +          "no-progress-bar" = true;
> +          "--no-color" = true;
> +          "--compare-checksums" = true;
> +          "--delete" = true;

Unfortunately the mkOptionDefault ended up with values that weren't properly processed by the module system and turning them into a CLI stumbled over them still being attrsets instead of their actual values.

I decided to go down a different route to avoid the submodule by just using `//` to mix in the user values.
