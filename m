From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Mon, 01 Nov 2021 15:48:53 +0000
Message-ID: <143836.rc740319457@nixpkgs.nixlore.dev>
In-Reply-To: <143836.rc739884146@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev> <143836.rc739884146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#discussion_r740319457
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11142,113 +11142,47 @@ with pkgs;
> [...]
> -  adoptopenjdk-openj9-bin-8 = if stdenv.isLinux
> -    then callPackage adoptopenjdk-bin-8-packages-linux.jdk-openj9 {}
> -    else callPackage adoptopenjdk-bin-8-packages-darwin.jdk-openj9 {};
> -
> -  adoptopenjdk-jre-openj9-bin-8 = if stdenv.isLinux
> -    then callPackage adoptopenjdk-bin-8-packages-linux.jre-openj9 {}
> -    else callPackage adoptopenjdk-bin-8-packages-darwin.jre-openj9 {};
> +  adoptopenjdk-bin-8-packages-linux  = javaPackages.compiler.adoptopenjdk-8.package-linux;

Wouldn't you still have to specify all keys to inherit?

So

```
  adoptopenjdk-bin-8-packages-darwin = javaPackages.compiler.adoptopenjdk-8.package-darwin;
  adoptopenjdk-hotspot-bin-8         = javaPackages.compiler.adoptopenjdk-8.jdk-hotspot;
  adoptopenjdk-jre-hotspot-bin-8     = javaPackages.compiler.adoptopenjdk-8.jre-hotspot;
  adoptopenjdk-openj9-bin-8          = javaPackages.compiler.adoptopenjdk-8.jdk-openj9;
  adoptopenjdk-jre-openj9-bin-8      = javaPackages.compiler.adoptopenjdk-8.jre-openj9;
```

would become

```
inherit (recurseIntoAttrs (callPackage ./adoptopenjdk-packages.nix { }))
  adoptopenjdk-bin-8-packages-darwin
  adoptopenjdk-hotspot-bin-8
  adoptopenjdk-jre-hotspot-bin-8
  adoptopenjdk-openj9-bin-8
  adoptopenjdk-jre-openj9-bin-8;
```

I can't really see how that is terser especially when considering that you would still need the intermediate file where all the renaming takes places. Using `//` isn't really an option since these packages are actually used elsewhere in the record.
