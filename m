From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: init at 0.8.0.0
Date: Fri, 04 Nov 2022 02:25:43 +0000
Message-ID: <199442.rc1013546981@nixpkgs.nixlore.dev>
In-Reply-To: <199442.patch.8b4a5f4d3efd@nixpkgs.nixlore.dev>
References: <199442@nixpkgs.nixlore.dev> <199442.patch.8b4a5f4d3efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199442#discussion_r1013546981
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1102,6 +1102,21 @@ self: super: builtins.intersectAttrs super {
> [...]
> +  tailwind = addBuildDepend
> +      # Overrides for tailwindcss copied from:
> +      # https://github.com/EmaApps/emanote/blob/master/nix/tailwind.nix
> +      (pkgs.nodePackages.tailwindcss.overrideAttrs (oa: {
> +        plugins = [
> +          pkgs.nodePackages."@tailwindcss/aspect-ratio"
> +          pkgs.nodePackages."@tailwindcss/forms"
> +          pkgs.nodePackages."@tailwindcss/language-server"

I think we can remove `"@tailwindcss/language-server"`. But the other plugins are generally used. Pretty much anything you can use in the Emanote HTML templates as a user can be added here.
