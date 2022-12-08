From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 1.50.0 -> 1.50.1
Date: Thu, 08 Dec 2022 08:31:39 +0000
Message-ID: <204182.rc1043062096@nixpkgs.nixlore.dev>
In-Reply-To: <204182.patch.0d5cfedbe4f5@nixpkgs.nixlore.dev>
References: <204182@nixpkgs.nixlore.dev> <204182.patch.0d5cfedbe4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204182#discussion_r1043062096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -3,23 +3,26 @@
> [...]
> -    hash = "sha256-wuNsmc7FBk05VgH+E4uwMJeZRTlqAUe6kLvHqCLAwEY=";
> +    hash = "sha256-UkgCNob4nazFO8xXyosV+11Sj4yveYBfgh7aw+/6Rlg=";
>    };
>  
>    pmb_test = "${repo}/test";
>  
> +  # Tests depend on sudo
> +  doCheck = stdenv.isLinux;

I assume sudo on Darwin only because it would not work on Linux either.
