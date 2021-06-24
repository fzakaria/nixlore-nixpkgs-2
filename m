From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Thu, 24 Jun 2021 05:48:32 +0000
Message-ID: <127933.rc657643793@nixpkgs.nixlore.dev>
In-Reply-To: <127933.patch.b29c2f97c37f@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev> <127933.patch.b29c2f97c37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#discussion_r657643793
X-GitHub-Login: tfc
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

i see many changes of the kind that would also be suggested by the tool `shellcheck` - did you run that tool on the result and got the inspiration for the tool from there?

Maybe we could have shellcheck run over the output automatically?
(In that case it might also help if the script would be less concatenated from nix snippets)
