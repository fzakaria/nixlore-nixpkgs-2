From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 04 Jul 2021 22:03:58 +0000
Message-ID: <124315.rc663562250@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc642039189@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc642039189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r663562250
X-GitHub-Login: jtojnar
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

The “issue” is that we essentially have two different ways of setting readable names. For automatically packaged extension, it comes from the `passthru.extensionSlug` field, while for the manually packaged, we set the name here. I would suggest unifying it.

But I would not block on this. We can resolve it later if we decide it is a reasonable change.
