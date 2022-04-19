From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 11:54:32 +0000
Message-ID: <169232.rc852960854@nixpkgs.nixlore.dev>
In-Reply-To: <169232.patch.e277cf18e20f@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.patch.e277cf18e20f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852960854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
> @@ -14,9 +20,23 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CIbHPKJa60SyJeFgF1Tux7RfJZBChhUVXR7HGa+gCtQ=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

This patch is not touching linux files so making it not conditional doesn't break anything. Making patches conditional increases the chance that with the next update the patch is forgotten when it no longer applies.
