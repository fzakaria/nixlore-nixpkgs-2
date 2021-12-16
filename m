From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.cryptsetup: fix build
Date: Thu, 16 Dec 2021 14:08:31 +0000
Message-ID: <148948.rc770569717@nixpkgs.nixlore.dev>
In-Reply-To: <148948.patch.3b16fd4ebf92@nixpkgs.nixlore.dev>
References: <148948@nixpkgs.nixlore.dev> <148948.patch.3b16fd4ebf92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148948#discussion_r770569717
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -26,7 +27,13 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ udev libuuid libaio ];
> +  buildInputs = lib.optionals udevSupport [
> +    udev
> +  ] ++ lib.optionals (!onlyLib) [
> +    libuuid
> +  ] ++ [
> +    libaio
> +  ];

I think it's clearer if the unconditional input (`libaio`) is at the start of `buildInputs` rather than the end.
