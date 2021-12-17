From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 17 Dec 2021 12:54:01 +0000
Message-ID: <148257.rc771372372@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc771279480@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc771279480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r771372372
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -104,7 +110,11 @@ mkYarnPackage rec {
>      '';
>    };
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru = {
> +    updateScript = ./update.sh;
> +    # keytar is optional while seshat isn't
> +    inherit keytar;

You wrote that nix ignores attributes on derivations if they aren't directly references in other attached environment variables. Can you point to documentation which describes how that is done and (assuming that assumption is correct) why `passthru` is ever necessary?
