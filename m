From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: updated runtime hash
Date: Thu, 16 Mar 2023 07:52:03 +0000
Message-ID: <221438.rc1138248070@nixpkgs.nixlore.dev>
In-Reply-To: <221438.patch.ca3d39623c53@nixpkgs.nixlore.dev>
References: <221438@nixpkgs.nixlore.dev> <221438.patch.ca3d39623c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221438#discussion_r1138248070
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -9,7 +9,7 @@ let
>      owner = "dotnet";
>      repo = "runtime";
>      rev = coreclr-version;
> -    sha256 = "sha256-kBYb0Uw1IzDTpsEyd02/5sliVHoLmZdGnpybneV0u7U=";
> +    sha256 = "sha256-5BYOvOMb5cPn9AWVN9G1h1PIHhUuCh1WeeWG/QSbtzU=";



So the hash was changed because we were tracking a branch, and that branch was updated, right?
I'd suggest pinning it to a tag this time, v7.0.4 came out yesterday. This should avoid future problems like that.

coreclr-version = "release/7.0"; ->   coreclr-version = "v7.0.4";
