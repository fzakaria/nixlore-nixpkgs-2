From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 30 May 2021 13:19:22 +0000
Message-ID: <124315.rc642075848@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc642039189@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc642039189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r642075848
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -26,4 +26,42 @@
>  
>    # That extension is broken because of https://github.com/NixOS/nixpkgs/issues/118612
>    #"flypie@schneegans.github.com" = null;
> +
> +  # These are overrides for the manually packaged ones.
> +  "appindicatorsupport@rgcjonas.gmail.com" = "appindicator";

You mean for the value of the attributes? This would result in some extensions being renamed (at least their attribute in `nixpkgs`), requiring an alias. As I learned, renaming extensions is a rather tricky topic (since the `extensionSlug` may contain errors), so I thought I'd leave them as they are now and do that some time later (the pnames need fixing as well, for Repology consistency).

Btw these lines cause some of the automatically packaged extensions to be renamed too. I consider this a good thing, because it previously was weird having the automatically and manually packaged extensions available under different attribute names.
