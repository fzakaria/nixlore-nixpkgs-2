From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Thu, 24 Jun 2021 11:48:14 +0000
Message-ID: <127933.rc657874414@nixpkgs.nixlore.dev>
In-Reply-To: <127933.rc657643793@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev> <127933.rc657643793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#discussion_r657874414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -121,26 +121,29 @@ let
>        fi
>  
>        # Create a directory for exchanging data with the VM.
> -      mkdir -p $TMPDIR/xchg
> +      mkdir -p "$TMPDIR/xchg"

shellcheck is usually pretty fast but the problem I with adding that is that we probably need to disable some checks and also add a lot more ignore comments at false positives.
