From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocm-related: 5.3.1 -> 5.3.3 & misc changes
Date: Fri, 25 Nov 2022 10:04:50 +0000
Message-ID: <202373.rc1032209560@nixpkgs.nixlore.dev>
In-Reply-To: <202373.patch.6bb3a9baee74@nixpkgs.nixlore.dev>
References: <202373@nixpkgs.nixlore.dev> <202373.patch.6bb3a9baee74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202373#discussion_r1032209560
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clang-ocl/default.nix b/pkgs/development/libraries/clang-ocl/default.nix
> @@ -1,21 +1,22 @@
> [...]
> +  version = finalAttrs.rocmVersion;
>  
>    src = fetchFromGitHub {
>      owner = "RadeonOpenCompute";
>      repo = "clang-ocl";
> -    rev = "rocm-${rocmVersion}";
> +    rev = "rocm-${finalAttrs.rocmVersion}";
>      hash = "sha256-uMSvcVJj+me2E+7FsXZ4l4hTcK6uKEegXpkHGcuist0=";

version change, but no hash change?
