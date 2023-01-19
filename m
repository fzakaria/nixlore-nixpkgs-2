From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: add darwin support
Date: Thu, 19 Jan 2023 15:59:03 +0000
Message-ID: <208373.rc1081480641@nixpkgs.nixlore.dev>
In-Reply-To: <208373.patch.6003306bd124@nixpkgs.nixlore.dev>
References: <208373@nixpkgs.nixlore.dev> <208373.patch.6003306bd124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208373#discussion_r1081480641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -19,6 +19,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [ ./threads.patch ] ++ [
> +    (fetchpatch {
> +      name = "missing-override.patch";
> +      url = "https://github.com/souffle-lang/souffle/commit/da2d778f0cca94f206686546fa56b9ffc738ad75.patch";
> +      sha256 = "Oefm3vRRwOyom94oGSOK2w9m23gkbJ++9gcWrdLlkyk=";
> +    })
> +  ];

```suggestion
  patches = [
    ./threads.patch
    (fetchpatch {
      name = "missing-override.patch";
      url = "https://github.com/souffle-lang/souffle/commit/da2d778f0cca94f206686546fa56b9ffc738ad75.patch";
      sha256 = "Oefm3vRRwOyom94oGSOK2w9m23gkbJ++9gcWrdLlkyk=";
    })
  ];
```
