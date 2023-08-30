From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 10:15:28 +0000
Message-ID: <252283.rc1310037777@nixpkgs.nixlore.dev>
In-Reply-To: <252283.rc1310013528@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev> <252283.rc1310013528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#discussion_r1310037777
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -510,6 +537,16 @@ in {
>          ];
>        }
>  
> +      # if cfg.enableBundledFccUnlockScripts is set, populate
> +      # networking.networkmanager.fccUnlockScripts with the values from
> +      # pkgs.modemmanager.passthru.fccUnlockScripts.

The unlock scripts are provided by modemmanager, not NetworkManager, even though it's in the "networkmanager" config namespace.

Moving this into a separate namespace is out of scope for this PR.
