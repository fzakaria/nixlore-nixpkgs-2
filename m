From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 00:52:42 +0000
Message-ID: <115121.rc587944717@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.070334a512ec@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.070334a512ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r587944717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -147,18 +152,25 @@ stdenv.mkDerivation rec {
> [...]
> -  '';
> +  postInstall = let
> +    script = ''
> +      # wscript does not install these for some reason
> +      install -vDm 644 "build/gtk2_ardour/ardour.xml" \
> +        -t "$out/share/mime/packages"
> +      install -vDm 644 "build/gtk2_ardour/ardour6.desktop" \
> +        -t "$out/share/applications"

```suggestion
      install -vDm 644 "build/gtk2_ardour/ardour.xml" -t "$out/share/mime/packages"
      install -vDm 644 "build/gtk2_ardour/ardour6.desktop" -t "$out/share/applications"
```
