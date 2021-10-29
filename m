From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.5 -> 2.6.0, fix broken build
Date: Fri, 29 Oct 2021 15:45:55 +0000
Message-ID: <143648.rc739343339@nixpkgs.nixlore.dev>
In-Reply-To: <143648.patch.676571688770@nixpkgs.nixlore.dev>
References: <143648@nixpkgs.nixlore.dev> <143648.patch.676571688770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143648#discussion_r739343339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -12,26 +12,18 @@ let
> [...]
> -    rev = "${pname}-${lib.replaceStrings ["."] ["_"] version}";
> -    sha256 = "0zbs04lkjbp7y92anmafl7gzamcnq1f147p13hc4byyvjk9rg6f7";
> +    rev = "${version}";
> +    sha256 = "1ik0x0b7s38d7n0aqhl31r0asxw6qcdb31hx9qydk87yg3n6rziv";
>    };
> -  patches = [
> -    # Fix build failure against samba 4.12.0rc1
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
