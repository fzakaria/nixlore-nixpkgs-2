From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 12:14:55 +0000
Message-ID: <203415.rc1033469670@nixpkgs.nixlore.dev>
In-Reply-To: <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev> <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#discussion_r1033469670
X-GitHub-Login: Mic92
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

Do you think it would make sense to have some default authorized key files that are included by default? It's quite convenient to not have pass parameters. This could be also added in a later PR.
