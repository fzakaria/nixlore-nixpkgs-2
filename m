From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make namazu package build
Date: Tue, 06 Jul 2021 15:10:12 +0000
Message-ID: <129400.rc664645361@nixpkgs.nixlore.dev>
In-Reply-To: <129400.patch.7100800ca6e8@nixpkgs.nixlore.dev>
References: <129400@nixpkgs.nixlore.dev> <129400.patch.7100800ca6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129400#discussion_r664645361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/namazu/default.nix b/pkgs/tools/text/namazu/default.nix
> @@ -1,30 +1,21 @@
> [...]
> -    url = "http://namazu.org/stable/${name}.tar.gz";
> +    url = "http://namazu.org/stable/${pname}-${version}.tar.gz";
>      sha256 = "1xvi7hrprdchdpzhg3fvk4yifaakzgydza5c0m50h1yvg6vay62w";
>    };
>  
> -  buildInputs = [ perl ];
> +  buildInputs = [ perl makeWrapper ];
> +  propagatedBuildInputs = [perlPackages.FileMMagic];

```suggestion
  buildInputs = [ perl ];
  nativeBuildInputs = [ makeWrapper ];
```
