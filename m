From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: use latest available lts java version to run
Date: Mon, 04 Oct 2021 13:53:05 +0000
Message-ID: <139971.rc721386936@nixpkgs.nixlore.dev>
In-Reply-To: <139971.patch.b5cc60755857@nixpkgs.nixlore.dev>
References: <139971@nixpkgs.nixlore.dev> <139971.patch.b5cc60755857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139971#discussion_r721386936
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6485,7 +6485,9 @@ with pkgs;
>  
>    keyfuzz = callPackage ../tools/inputmethods/keyfuzz { };
>  
> -  keystore-explorer = callPackage ../applications/misc/keystore-explorer { };
> +  keystore-explorer = callPackage ../applications/misc/keystore-explorer {
> +    jdk = jdk11;

I'm personally not a fan of this pattern, since `jdk` already has a default value (other than `jdk11`). It can be a bit confusing when reading the `default.nix` and assuming that the package uses the default `jdk` version.

[Apparently](https://discourse.nixos.org/t/package-version-arguments-vs-generic-package-arguments/9071/7) there is no clear consensus though, so your opinion is as good as mine. Just wanted to mention it :)
