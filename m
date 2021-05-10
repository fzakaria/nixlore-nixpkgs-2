From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 12:31:53 +0000
Message-ID: <122439.rc629319065@nixpkgs.nixlore.dev>
In-Reply-To: <122439.rc629277848@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev> <122439.rc629277848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#discussion_r629319065
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -715,7 +715,7 @@ in
>                (submodule {
>                  options = {
>                    onion = mkOption {
> -                    type = strMatching "[a-z2-7]{16}(\\.onion)?";
> +                    type = strMatching "[a-z2-7]{16,56}(\\.onion)?";

Hi there :) `HidServAuth` is only for v2 hidden services hence v3 onion addresses must not be supported here. Indeed `".onion"` does not appear to be optional (but I've not watched the source code to verify), so we may either require it or use `removeSuffix ".onion" settings.onion + ".onion"` as you prefer.
By the way, everything related to v2 hidden services have been [removed since tor-0.4.6.1-alpha](https://github.com/torproject/tor/commit/330aec798b9a880b1f0abd65a6b7a180f7929992) hence we'll also have to remove those options when upgrading Nixpkgs' tor.
For migrating your onion services' configuration adapt `relay.hiddenServices.authorizeClient.{authType,clientNames}` into v3 settings in `relay.onionServices.authorizedClients`.
