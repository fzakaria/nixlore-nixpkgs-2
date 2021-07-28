From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Wed, 28 Jul 2021 15:59:51 +0000
Message-ID: <116578.rc678443675@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc678241309@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc678241309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r678443675
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,151 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Open ports in the firewall for the server.
> +      '';
> +    };
> +
> +    withNpmAndGcc = mkOption {

> yep, until we can get ecosystem like node red to become nix way friendly, then stuff like can't be run natively on nix. A chicken and egg problem. Maybe we should lay the egg, make chicken, then ask the chicken to lay egg's differently.

It runs fine on Nix. What does native mean? There is no way we're ever going to incorporate other package ecosystems 100% into expressions, the problem is the underlying software. We cannot support something that wants to use a different package ecosystem, using the Nix language. All we can do is give those pieces of software access to whatever pieces of software they want at runtime, so they can do their thing. Which is all any other package manager does and ever will be capable of doing.
