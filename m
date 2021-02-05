From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Fri, 05 Feb 2021 06:38:35 +0000
Message-ID: <108590.rc570750629@nixpkgs.nixlore.dev>
In-Reply-To: <108590.patch.9d5cece352e8@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.patch.9d5cece352e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r570750629
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -254,6 +273,8 @@ let
>  
>      # TODO(matthewbauer):
>      # To be removed, once I figure out how to build a newer Security version.
> -    Security      = applePackage "Security/boot.nix" "osx-10.9.5"      "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
> +    Security        = applePackage "Security/boot.nix" "osx-10.9.5"      "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
>    };
> +
> +  packages = developerToolsPackages_11_3_1 // macosPackages_11_0_1 // stubPackages;

Is the order here correct? Should stub packages take precedence over everything else?

I have #105026 locally and it tries to install `libutil-47.30.1-osx-10.12.6`, which doesn't seem right (and it also fails, because 10.12 doesn't know anything about aarch64).

cc @thefloweringash
