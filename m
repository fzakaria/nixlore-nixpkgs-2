From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Thu, 24 Jun 2021 07:18:05 +0000
Message-ID: <127933.rc657688343@nixpkgs.nixlore.dev>
In-Reply-To: <127933.rc657643793@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev> <127933.rc657643793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#discussion_r657688343
X-GitHub-Login: rnhmjoj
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

Yes, I run shellcheck on the `result/bin/run-machine-vm` script and applied the changes to the Nix code.
I guess It could be added as a `checkPhase` to the writer functions (`writeShellScript`, etc.), but I'm not sure what the performance penality would be.
