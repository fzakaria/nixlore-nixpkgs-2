From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin packages: Get ready for cross
Date: Tue, 11 May 2021 16:58:48 +0000
Message-ID: <122527.rc630362474@nixpkgs.nixlore.dev>
In-Reply-To: <122527.rc629832420@nixpkgs.nixlore.dev>
References: <122527@nixpkgs.nixlore.dev> <122527.rc629832420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122527#discussion_r630362474
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -220,17 +220,22 @@ let
> [...]
> +  applePackage'_ = stdenv: namePath: version: sdkName: sha256:
>      let
>        pname = builtins.head (lib.splitString "/" namePath);
> -      appleDerivation = appleDerivation' pname version sdkName sha256;
> -      callPackage = self.newScope { inherit appleDerivation; };
> +      appleDerivation' = stdenv: appleDerivation'' stdenv pname version sdkName sha256;
> +      appleDerivation = appleDerivation' stdenv;
> +      callPackage = self.newScope { inherit appleDerivation' appleDerivation; };

Well `appleDerivation'` takes an arbitrary `stdenv`. I think I would like that to just replace `appleDerivation` eventually.
