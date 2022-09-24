From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 24 Sep 2022 18:06:02 +0000
Message-ID: <192285.rc979283442@nixpkgs.nixlore.dev>
In-Reply-To: <192285.r1119313680@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.r1119313680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r979283442
X-GitHub-Login: ghost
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

```suggestion
                lib.mapAttrs (_: val: replaceSec' args val)
```
