From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 30 May 2021 14:57:42 +0000
Message-ID: <124315.rc642088421@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc642039189@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc642039189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r642088421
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

I meant that we would add `passthru.extensionSlug` containing manually selected `pname` to the manually packaged extensions and then `mapReadableNames` would use that without the need to define aliases here. But maybe having the names for manually packaged extensions is more sensible approach. Not sure.
