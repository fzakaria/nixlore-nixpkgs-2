From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: add darwin support
Date: Wed, 04 Jan 2023 14:19:17 +0000
Message-ID: <208373.rc1061529163@nixpkgs.nixlore.dev>
In-Reply-To: <208373.patch.6003306bd124@nixpkgs.nixlore.dev>
References: <208373@nixpkgs.nixlore.dev> <208373.patch.6003306bd124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208373#discussion_r1061529163
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -19,6 +19,17 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-wdTBSmyA2I+gaSV577NNKA2oY2fdVTGmvV7h15NY1tU=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [ ./threads.patch ] ++ [
> +    (fetchpatch {
> +      name = "missing-override.patch";
> +      url =
> +        "https://github.com/souffle-lang/souffle/commit/da2d778f0cca94f206686546fa56b9ffc738ad75.patch";

```suggestion
      url = "https://github.com/souffle-lang/souffle/commit/da2d778f0cca94f206686546fa56b9ffc738ad75.patch";
```

Otherwise LGTM.
