From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: cross-compilation fixes
Date: Fri, 05 Mar 2021 14:37:03 +0000
Message-ID: <115195.rc588341339@nixpkgs.nixlore.dev>
In-Reply-To: <115195.patch.bee4bf5a4c11@nixpkgs.nixlore.dev>
References: <115195@nixpkgs.nixlore.dev> <115195.patch.bee4bf5a4c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115195#discussion_r588341339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -83,111 +70,120 @@ let
> [...]
>  
> -    bootstrap = stdenv.mkDerivation rec {
> -      pname = "nim-bootstrap";
> -      version = "0.20.0";
> +    src = fetchgit {
> +      # A Git checkout is much smaller than a GitHub tarball.
> +      url = "https://github.com/nim-lang/csources.git";
> +      rev = "v" + version;

```suggestion
      rev = "v${version}";
```
