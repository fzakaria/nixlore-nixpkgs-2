From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: include variable version into fetch URI
Date: Fri, 26 Mar 2021 12:28:41 +0000
Message-ID: <117679.rc602242333@nixpkgs.nixlore.dev>
In-Reply-To: <117679.patch.7c521d1060b1@nixpkgs.nixlore.dev>
References: <117679@nixpkgs.nixlore.dev> <117679.patch.7c521d1060b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117679#discussion_r602242333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
> @@ -1,18 +1,20 @@
> [...]
> +  minorVersion = "105";
> +  fullVersion = "${majorVersion}.${minorVersion}";
>  in
>  fetchzip {
> -  name = "${pname}-${version}";
> -  url = "http://vollkorn-typeface.com/download/vollkorn-4-105.zip";
> +  name = "${pname}-${fullVersion}";
> +  url = "http://vollkorn-typeface.com/download/vollkorn-${majorVersion}-${minorVersion}.zip";

```suggestion
  url = "http://vollkorn-typeface.com/download/vollkorn-${replaceStrings ['.'] ['-'] version}.zip";
```
this can be done a bit more elegant. Not sure if it is replaceStrings or lib.replaceStrings or builtins.replaceStrings.
