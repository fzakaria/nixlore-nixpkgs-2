From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Tue, 25 Apr 2023 11:12:57 +0000
Message-ID: <209203.rc1176364132@nixpkgs.nixlore.dev>
In-Reply-To: <209203.patch.c19472b46e83@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev> <209203.patch.c19472b46e83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#discussion_r1176364132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notesnook/default.nix b/pkgs/applications/misc/notesnook/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      install -Dm444 ${appimageContents}/notesnook.png -t $out/share/pixmaps
> +      substituteInPlace $out/share/applications/notesnook.desktop \
> +        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
> +    '';
> +  };
> +
> +  darwin = stdenv.mkDerivation {
> +    inherit name src meta;

```suggestion
    inherit pname version src meta;
```
