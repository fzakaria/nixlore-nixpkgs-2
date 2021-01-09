From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmdstan: bump to 2.25.0
Date: Sat, 09 Jan 2021 11:50:50 +0000
Message-ID: <108843.rc554398523@nixpkgs.nixlore.dev>
In-Reply-To: <108843.patch.f2749e0ad594@nixpkgs.nixlore.dev>
References: <108843@nixpkgs.nixlore.dev> <108843.patch.f2749e0ad594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108843#discussion_r554398523
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cmdstan/default.nix b/pkgs/development/compilers/cmdstan/default.nix
> @@ -1,16 +1,30 @@
> [...]
> +  version = "2.25.0";
> +in stdenv.mkDerivation {
> +  name = "${name}-${version}";
>  
>    src = fetchurl {
> -    url = "https://github.com/stan-dev/cmdstan/releases/download/v2.17.1/cmdstan-2.17.1.tar.gz";
> -    sha256 = "1vq1cnrkvrvbfl40j6ajc60jdrjcxag1fi6kff5pqmadfdz9564j";
> +    url =

```
  src = fetchFromGitHub {
    owner = "stan-dev";
    repo = pname;
    rev = "v${version}";
    sha256 = "TODO";
  };
```
