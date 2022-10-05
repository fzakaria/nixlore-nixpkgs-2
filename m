From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk*: fix darwin eval failure
Date: Wed, 05 Oct 2022 12:34:43 +0000
Message-ID: <194255.rc987869522@nixpkgs.nixlore.dev>
In-Reply-To: <194255.patch.81b9d5cab6f4@nixpkgs.nixlore.dev>
References: <194255@nixpkgs.nixlore.dev> <194255.patch.81b9d5cab6f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194255#discussion_r987869522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -45,7 +45,11 @@ in {
>      mkBootstrap = adoptopenjdk: path: args:
>        /* adoptopenjdk not available for i686, so fall back to our old builds for bootstrapping */
>        if   adoptopenjdk.jdk-hotspot.meta.available
> -      then adoptopenjdk.jdk-hotspot.override { gtkSupport = false; }
> +      then
> +        # only linux has the gtkSupport option
> +        if stdenv.isLinux
> +        then adoptopenjdk.jdk-hotspot.override { gtkSupport = false; }

Ideally adoptopenjdk.jdk-hotspot should take the flag on all platforms and complain if gtkSupport is true whne on darwin.
