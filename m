From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgourou: init at 0.8.1
Date: Wed, 22 Mar 2023 21:05:28 +0000
Message-ID: <222537.rc1145407845@nixpkgs.nixlore.dev>
In-Reply-To: <222537.patch.958836a059a1@nixpkgs.nixlore.dev>
References: <222537@nixpkgs.nixlore.dev> <222537.patch.958836a059a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222537#discussion_r1145407845
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/updfparser/default.nix b/pkgs/development/libraries/updfparser/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "https://indefero.soutade.fr/p/updfparser/source/download/${rev}/";
> +    sha256 = "sha256-Kt1QDj7E0GaT615kJW2MQKF9BeU5U7/95TQKODpxgNI=";
> +    extension = "zip";
> +  };
> +
> +  buildPhase = ''
> +    make BUILD_STATIC=1 BUILD_SHARED=1
> +  '';

```suggestion
  makeFlags = [
    "BUILD_STATIC=1"
    "BUILD_SHARED=1"
  ];
```
