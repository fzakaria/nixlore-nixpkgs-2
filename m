From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspectj: 1.5.2 -> 1.9.6
Date: Tue, 25 Aug 2020 05:50:16 +0000
Message-ID: <96209.rc476193004@nixpkgs.nixlore.dev>
In-Reply-To: <96209.patch.258fe5828d88@nixpkgs.nixlore.dev>
References: <96209@nixpkgs.nixlore.dev> <96209.patch.258fe5828d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96209#discussion_r476193004
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/aspectj/default.nix b/pkgs/development/compilers/aspectj/default.nix
> @@ -1,12 +1,14 @@
>  {stdenv, fetchurl, jre}:
>  
>  stdenv.mkDerivation rec {
> -  name = "aspectj-1.5.2";
> +  pname = "aspectj";
> +  version = "1.9.6";
> +  versionSnakeCase = builtins.replaceStrings ["."] ["_"] version;

```suggestion
```

Use something like

```nix
  src = let
    versionSnakeCase = builtins.replaceStrings ["."] ["_"] version;
  in fetchurl {
    url = "http://archive.eclipse.org/tools/aspectj/${name}.jar";
    sha256 = "1b3mx248dc1xka1vgsl0jj4sm0nfjsqdcj9r9036mvixj1zj3nmh";
    url = "https://github.com/eclipse/org.aspectj/releases/download/V${versionSnakeCase}/aspectj-${version}.jar";
    sha256 = "02jh66l3vw57k9a4dxlga3qh3487r36gyi6k2z2mmqxbpqajslja";
  };
```

We should avoid adding unnecessary environment variables to the build environment.
