From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Sat, 14 Oct 2023 09:54:49 +0000
Message-ID: <260962.rc1359291391@nixpkgs.nixlore.dev>
In-Reply-To: <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1359291391
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,193 @@
> [...]
> +          type = bool;
> +        };
> +        username = mkOption {
> +          default = null;
> +          description = mdDoc "Username for this DDNS provider.";
> +          type = nullOr str;
> +        };
> +        password = mkOption {

I'm not sure if it's a blocker, but personally I can't/won't use this module before it has a passwordFile option that doesn't leak secrets.

Btw, here's another inadyn NixOS module I saw recently, in case it can provide some inspiration: https://github.com/Mic92/sops-nix/issues/412#issue-1920132366.
