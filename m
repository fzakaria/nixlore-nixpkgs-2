From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Sat, 15 Aug 2020 07:18:17 +0000
Message-ID: <95437.rc470948704@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470892283@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470892283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r470948704
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -1,50 +1,60 @@
> [...]
> +    gobject-introspection
> +    gtk3
>    ];
>  
> -  propagatedBuildInputs = [
> -    pygtk
> +  propagatedBuildInputs = with python3.pkgs; [
> +    distutils_extra

I guess no. It should be in `nativeBuildInputs`, as it used to be in the past, although it's a Python dep.
