From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Sat, 25 Jul 2020 06:05:19 +0000
Message-ID: <93659.rc460370636@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r460370636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,271 @@
> [...]
> +          RestartSec = 5;
> +          StateDirectory = ["gnupg" "gnupg/empty"];
> +          StateDirectoryMode = "700";
> +        };
> +      };
> +    } //
> +    lib.mapAttrs' (target: secret:
> +      lib.nameValuePair (lib.removeSuffix ".service" secret.service) {

So does this service starts a new gnupg daemon? Because it bind mounts `/var/lib/gnupg/empty`?
