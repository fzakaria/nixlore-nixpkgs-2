From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Sat, 25 Feb 2023 19:11:34 +0000
Message-ID: <217424.rc1117964629@nixpkgs.nixlore.dev>
In-Reply-To: <217424.rc1117649661@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.rc1117649661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117964629
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/zix/default.nix b/pkgs/development/libraries/audio/zix/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "drobilla";
> +    repo = pname;
> +    rev = "262d4a1522c38be0588746e874159da5c7bb457d";
> +    hash = "sha256-3vuefgnirM4ksK3j9sjBHgOmx0JpL+6tCPb69/7jI00=";
> +  };
> +in stdenv.mkDerivation {
> +  inherit pname version src;

If you don't want to use `rec` you could also do
```nix
let
  name = "zix";
in stdenv.mkDerivation {
  pname = name;
  version = "unstable-2023-02-13";
  src = fetchFromGitLab {
    owner = "drobilla";
    repo = name;
    rev = "262d4a1522c38be0588746e874159da5c7bb457d";
    hash = "sha256-3vuefgnirM4ksK3j9sjBHgOmx0JpL+6tCPb69/7jI00=";
  };
```
