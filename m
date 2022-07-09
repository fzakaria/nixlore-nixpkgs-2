From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Sat, 09 Jul 2022 22:40:32 +0000
Message-ID: <177579.rc917315578@nixpkgs.nixlore.dev>
In-Reply-To: <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r917315578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
> @@ -1,55 +1,106 @@
> [...]
> -    cp -R * $out
> +stdenv.mkDerivation rec {
> +  pname = "gnatboot";
> +  version = "11.2.0-4";
> +  src = fetchzip {
> +    url =
> +      "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-"
> +      + version + "/gnat-x86_64-linux-" + version + ".tar.gz";

```suggestion
  version = "11.2.0-4";

  src = fetchzip {
    url = "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-${version}/gnat-x86_64-linux-${version}.tar.gz";
```
