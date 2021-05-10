From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 11:44:19 +0000
Message-ID: <122439.rc629289443@nixpkgs.nixlore.dev>
In-Reply-To: <122439.rc629277848@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev> <122439.rc629277848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#discussion_r629289443
X-GitHub-Login: dotlambda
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

Btw, do you know if `.onion` is actually optional? That's not mentioned on https://2019.www.torproject.org/docs/tor-manual.html.en#HidServAuth, but that documentation is outdated anyway and doesn't even mention v3 addresses.
