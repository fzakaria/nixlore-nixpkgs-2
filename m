From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 21:32:46 +0000
Message-ID: <203415.rc1034068758@nixpkgs.nixlore.dev>
In-Reply-To: <203415.rc1033469670@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.rc1033469670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1034068758
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
> @@ -0,0 +1,77 @@
> [...]
> +}
> +
> +while (( $# )); do
> +    arg=$1; shift 1
> +    case "$arg" in
> +        --ssh-authorized-keys)
> +            (( $# )) || usage
> +            authorizedKeysFile=$1; shift 1

Yes, possibly; I erred on the side of maintaining the current behaviour of a vanilla installer image by default. I also thought about transferring over the SSH host keys, but since a resulting NixOS installation would probably end up generating new keys anyway I thought it wasn't worth the bother.
