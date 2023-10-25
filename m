From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Wed, 25 Oct 2023 23:15:30 +0000
Message-ID: <257780.rc1372408886@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1372408886
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,243 +1,54 @@
> [...]
> +        pythonPackages = python310Packages;
> +
> +        withPackages = callPackage ./wrapper.nix {
> +          blender = packages."blender_${version}";
> +          pythonPackages = packages."blender_${version}".pythonPackages;
> +        };
> +
> +        inherit jackaudioSupport hipSupport cudaSupport colladaSupport spaceNavSupport waylandSupport;

You don't have to manually pass `cudaSupport`&c into `callPackage` arguments, you can just move all of the `config` and `isLinux` refernces to your `generic.nix`
