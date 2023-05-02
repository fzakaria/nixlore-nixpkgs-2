From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Tue, 02 May 2023 14:57:48 +0000
Message-ID: <227914.rc1182672991@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.1e88aa259497@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.1e88aa259497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1182672991
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
> @@ -27,12 +19,113 @@ let
> [...]
>    '';
> +
> +  # Maintenance note:
> +  # Build steps have been adapted from build-aux/bootstrap.sh.in
> +  # as well as the live-bootstrap project
> +  # https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/mes-0.24.2/mes-0.24.2.kaem
> +
> +  # Maintenance note: list of source files derived from build-aux/configure-lib.sh

no way to use the upstream scripts?

perhaps the configure-lib could be used to populate the env vars with the `. ./config.sh` removed
