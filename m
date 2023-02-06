From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Mon, 06 Feb 2023 21:51:15 +0000
Message-ID: <210902.rc1097958280@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1097958280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tvbrowser/default.nix b/pkgs/applications/misc/tvbrowser/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
> +      ln -s $out/share/${pname}/imgs/${pname}$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/${pname}.png
> +    done
> +
> +    mkdir -p $out/bin
> +    makeWrapper  \
> +        $out/share/${pname}/${pname}.sh  \
> +        $out/bin/${pname}  \

Not every string that matches pname should be substituted. That makes the code harder to read.
