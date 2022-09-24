From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 24 Sep 2022 18:48:20 +0000
Message-ID: <192285.rc979288674@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc979283442@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc979283442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r979288674
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/akkoma.nix b/nixos/modules/services/networking/akkoma.nix
> @@ -0,0 +1,522 @@
> [...]
> +            replaceSec' = {}@args: v: with builtins;
> +              if isSecret v then
> +                hashString "sha256" v._secret
> +              else if isAttrs v then
> +                listToAttrs
> +                  (lib.mapAttrsToList
> +                    (key: val: { name = key; value = replaceSec' args val; })
> +                    v)

Thanks, that must be some relic from when I tried out various solutions to generating the config.
