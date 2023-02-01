From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: add AppImage derivation
Date: Wed, 01 Feb 2023 13:48:59 +0000
Message-ID: <207081.rc1093249049@nixpkgs.nixlore.dev>
In-Reply-To: <207081.patch.1aab9c281fae@nixpkgs.nixlore.dev>
References: <207081@nixpkgs.nixlore.dev> <207081.patch.1aab9c281fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207081#discussion_r1093249049
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah-bin/default.nix b/pkgs/applications/misc/golden-cheetah-bin/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p $out/share/pixmaps
> +    cp ${appimageContents}/GoldenCheetah.desktop $out/share/applications/
> +    cp ${appimageContents}/gc.png $out/share/pixmaps/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Performance software for cyclists, runners and triathletes. This version includes the API Tokens for e.g. Strava";
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    broken = !stdenv.isx86_64;
```

Upstream only packages appimages for x86_64, yet another reason to have both packages. :)
