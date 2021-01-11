From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lensfun: update lensfun databases
Date: Mon, 11 Jan 2021 01:41:11 +0000
Message-ID: <108991.rc554656173@nixpkgs.nixlore.dev>
In-Reply-To: <108991.patch.9137be6daa62@nixpkgs.nixlore.dev>
References: <108991@nixpkgs.nixlore.dev> <108991.patch.9137be6daa62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108991#discussion_r554656173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
> @@ -1,24 +1,43 @@
> [...]
>  
> +  # replace database with a more recent snapshot
> +  postUnpack = ''
> +    rm -R source/data/db
> +    cp -R ${lensfunDatabase}/data/db source/data
> +  '';
> +
>    nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
