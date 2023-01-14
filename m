From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmaxima: 22.05.0 -> 22.12.0
Date: Sat, 14 Jan 2023 19:02:03 +0000
Message-ID: <210361.rc1070385945@nixpkgs.nixlore.dev>
In-Reply-To: <210361.patch.89d4b2b4df27@nixpkgs.nixlore.dev>
References: <210361@nixpkgs.nixlore.dev> <210361.patch.89d4b2b4df27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210361#discussion_r1070385945
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wxmaxima/default.nix b/pkgs/applications/science/math/wxmaxima/default.nix
> @@ -11,20 +11,22 @@
> [...]
>  
>    buildInputs = [
>      wxGTK
>      maxima
>      # So it won't embed svg files into headers.
>      gnome.adwaita-icon-theme
> +    # So it won't crash under Sway.
> +    glib

`glib` is missing as an argument, causing the build to fail.
