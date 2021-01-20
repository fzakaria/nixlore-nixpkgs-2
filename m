From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Wed, 20 Jan 2021 01:49:51 +0000
Message-ID: <108590.rc560619500@nixpkgs.nixlore.dev>
In-Reply-To: <108590.rc559204620@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.rc559204620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r560619500
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -135,125 +138,135 @@ let
> [...]
>  
>      # TODO(matthewbauer):
>      # To be removed, once I figure out how to build a newer Security version.
> -    Security      = applePackage "Security/boot.nix" "osx-10.9.5"      "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
> +    Security        = applePackageOnSDK "Security/boot.nix" "osx-10.9.5"      "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
>    };
> +
> +  packages = developerToolsPackages // macosPackages // stubPackages;

Well, my thought was that we could still hold on including definitions `developerToolsPackages` and `macosPackages` until at least one of the updated frameworks is used. But if you are confident that it will work out the way you've designed, then we could try.
