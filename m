From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfel: fix build on aarch64-darwin
Date: Tue, 01 Nov 2022 17:39:46 +0000
Message-ID: <198947.rc1010719695@nixpkgs.nixlore.dev>
In-Reply-To: <198947.patch.eb82321149ff@nixpkgs.nixlore.dev>
References: <198947@nixpkgs.nixlore.dev> <198947.patch.eb82321149ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198947#discussion_r1010719695
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/apfel/default.nix b/pkgs/development/libraries/physics/apfel/default.nix
> @@ -11,13 +11,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-fRdJ+C92tEC75iUwP9Tmm/EswrlA52eUo5fBjfieH9o=";
>    };
>  
> +  nativeBuildInputs = [ autoreconfHook ];

Can we make this optional, or add a comment that this is for aarch64-darwin
