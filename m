From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Fri, 23 Oct 2020 16:56:47 +0000
Message-ID: <90430.rc511016511@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r511016511
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
> @@ -9,11 +11,18 @@ stdenv.mkDerivation rec {
>      sha256 = "0cdvbancr7y4nrj8257y5n45hmhizr8isynagy4fpsnpammv8pi6";
>    };
>  
> +  postUnpack = lib.optionalString pythonSupport ''
> +    substituteInPlace $sourceRoot/configure \
> +      --replace "/usr/include/python" "${python}/include/python"
> +    substituteInPlace $sourceRoot/configure.ac \
> +      --replace "/usr/include/python" "${python}/include/python"

```suggestion
      --replace "/usr/include/python" "${lib.getDev python}/include/python"
```
