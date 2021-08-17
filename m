From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: fix gsettings schemas
Date: Tue, 17 Aug 2021 21:59:21 +0000
Message-ID: <134523.rc690752330@nixpkgs.nixlore.dev>
In-Reply-To: <134523.patch.cc222b4fea66@nixpkgs.nixlore.dev>
References: <134523@nixpkgs.nixlore.dev> <134523.patch.cc222b4fea66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134523#discussion_r690752330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -11,7 +11,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-KhNhJ2xsw1g2yemwP6NQmJvk4cxZAQQNPEUBuLso5qM=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    glib
> +    makeWrapper
> +    wrapGAppsHook

This now double wraps.
