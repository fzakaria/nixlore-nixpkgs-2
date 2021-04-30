From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard module: generatePrivateKeyFile: Fix chmod security race
Date: Fri, 30 Apr 2021 16:45:18 +0000
Message-ID: <121294.rc624017968@nixpkgs.nixlore.dev>
In-Reply-To: <121294.rc624016394@nixpkgs.nixlore.dev>
References: <121294@nixpkgs.nixlore.dev> <121294.rc624016394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121294#discussion_r624017968
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -246,12 +246,16 @@ let
> [...]
> +          mkdir -p --mode 0755 "${dirOf values.privateKeyFile}"
> +
>            if [ ! -f "${values.privateKeyFile}" ]; then
> -            touch "${values.privateKeyFile}"
> -            chmod 0600 "${values.privateKeyFile}"
> +            # Ensure private key file cannot be read by other users ahead of creation.
> +            (set -e; umask 077; touch "${values.privateKeyFile}")
>              wg genkey > "${values.privateKeyFile}"

That's also possible and closer to what e.g. Archwiki does. I hadn't done it to stay closer to what it is now, but you're right, might as well do it directly.

I'll change it.
