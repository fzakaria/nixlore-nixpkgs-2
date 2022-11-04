From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: init at 0.8.0.0
Date: Fri, 04 Nov 2022 02:29:33 +0000
Message-ID: <199442.rc1013548371@nixpkgs.nixlore.dev>
In-Reply-To: <199442.rc1013546981@nixpkgs.nixlore.dev>
References: <199442@nixpkgs.nixlore.dev> <199442.rc1013546981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199442#discussion_r1013548371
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

> Anyway, @srid I am a bet weary about the tailwindcss overrides. I have just copied them, but do you maybe have a bit of documentation for why those are needed. I looked for that in the tailwind README on hackage. I don‘t like the idea, that this is bespoke knowledge only present in your flake and nixpkgs.

I should probably expand the README of https://github.com/srid/tailwind-haskell .... but since `tailwind` Haskell package is responsible for mainly compiling the classes to produce a final `.css`, I would say depending on all plugins that are useful in that compilation step is what is relevant. That means (AFAIU) all the plugins here except `langauge-server`.
