From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.04 -> 17.05
Date: Thu, 09 Mar 2023 16:07:29 +0000
Message-ID: <217846.rc1131256642@nixpkgs.nixlore.dev>
In-Reply-To: <217846.patch.cf7cd6f15156@nixpkgs.nixlore.dev>
References: <217846@nixpkgs.nixlore.dev> <217846.patch.cf7cd6f15156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217846#discussion_r1131256642
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -22,40 +22,33 @@ stdenv.mkDerivation rec {
>      '';
>    };
>  
> -  # Default makefile is full of impurities on Darwin. The patch doesn't hurt Linux so I'm leaving it unconditional
> -  postPatch = ''

> prePatch was not being used due to no patches being present

There is only `postPatch` and the `patchPhase` runs the hooks unless overridden or disabled even when there are no patches:

https://github.com/NixOS/nixpkgs/blob/287805fcb77f914fb53add71eabfe274dd6e9f55/pkgs/stdenv/generic/setup.sh#L1200
