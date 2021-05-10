From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 11:23:34 +0000
Message-ID: <122439.rc629277848@nixpkgs.nixlore.dev>
In-Reply-To: <122439.patch.169b3e3a999e@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev> <122439.patch.169b3e3a999e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#discussion_r629277848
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

```suggestion
                    type = strMatching "([a-z2-7]{16}|[a-z2-7]{56})(\\.onion)?";
```
