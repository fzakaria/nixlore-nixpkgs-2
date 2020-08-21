From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Fri, 21 Aug 2020 17:58:39 +0000
Message-ID: <95875.rc474846053@nixpkgs.nixlore.dev>
In-Reply-To: <95875.patch.91aed208f515@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev> <95875.patch.91aed208f515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#discussion_r474846053
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -17,20 +17,19 @@
> [...]
> -                              (stdenv.targetPlatform.config + "-")
> -    + basename;
> +  pname = targetPrefix + basename;
> +  version = "9.2";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/gdb/${basename}.tar.xz";
> +    url = "mirror://gnu/gdb/${pname}-${version}.tar.xz";

Thanks! Looks good, except for one small quibble:
```suggestion
    url = "mirror://gnu/gdb/${basename}-${version}.tar.xz";
```
Since we never want the target prefix in the url.
