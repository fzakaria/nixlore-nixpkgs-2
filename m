From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Tue, 28 Sep 2021 20:38:19 +0000
Message-ID: <127933.rc717945318@nixpkgs.nixlore.dev>
In-Reply-To: <127933.patch.b29c2f97c37f@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev> <127933.patch.b29c2f97c37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#discussion_r717945318
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -121,26 +121,29 @@ let
> [...]
> -        '' else ""}
> -      '' else ""}
> +        ''}
> +      ''}
>  
> -      cd $TMPDIR
> -      idx=0
> +      cd "$TMPDIR" || exit 1

Might it be better to use a simple `set -e` on the script rather than all these explicit exits?
