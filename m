From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 27 Mar 2022 09:57:25 +0000
Message-ID: <164982.rc835881871@nixpkgs.nixlore.dev>
In-Reply-To: <164982.patch.a8bc4ffbf19e@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.patch.a8bc4ffbf19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r835881871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cgreen/default.nix b/pkgs/development/libraries/cgreen/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-aQrfsiPuNrEMscZrOoONiN665KlNmnOiYj9ZIyzW304=";
>    };
>  
> +  postPatch = ''
> +    grep -rIl '/usr/bin/nm' . | xargs sed -i 's#/usr/bin/nm#nm#g'

```suggestion
    substituteInPlace tools/tests/discoverer_acceptance_tests.c \
      --replace "/usr/bin/nm" "nm"
```
Where is nm coming from? Can we hardcode the path to the package?
