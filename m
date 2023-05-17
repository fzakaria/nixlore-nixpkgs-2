From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Wed, 17 May 2023 20:30:52 +0000
Message-ID: <232314.rc1197021415@nixpkgs.nixlore.dev>
In-Reply-To: <232314.patch.d6ca06e7e211@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev> <232314.patch.d6ca06e7e211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#discussion_r1197021415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vectorscan/default.nix b/pkgs/development/libraries/vectorscan/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildInputs = [
> +    boost
> +  ];
> +
> +  cmakeFlags = lib.optional (enableShared) [
> +    "-DBUILD_STATIC_AND_SHARED=ON"
> +  ] ++ lib.optional (stdenv.hostPlatform.system == "x86_64-linux") [

```suggestion
  ] ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
```
