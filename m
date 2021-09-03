From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Fri, 03 Sep 2021 06:25:03 +0000
Message-ID: <136489.rc701615748@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r701615748
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/build-nim-package/default.nix b/pkgs/development/nim-packages/build-nim-package/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      nim c --nimcache:$TMPDIR nim_builder
> +    '';
> +    installPhase = ''
> +      install -Dt $out/bin nim_builder
> +    '';
> +  };
> +
> +in { nativeBuildInputs ? [ ],

There are two consecutive comma. This is making nixpkgs-review fail.
