From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Mon, 01 Nov 2021 14:54:14 +0000
Message-ID: <143836.rc740275802@nixpkgs.nixlore.dev>
In-Reply-To: <143836.rc739884146@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev> <143836.rc739884146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#discussion_r740275802
X-GitHub-Login: SuperSandro2000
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

We would remove about a 100 lines from all-packages which is aleady way to big and it would be really nice to group those big chunk of entries into another file.
