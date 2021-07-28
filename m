From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Wed, 28 Jul 2021 15:55:14 +0000
Message-ID: <116578.rc678439494@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc678241309@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc678241309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r678439494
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

> Thanks for the context. It sounds like the option doesn't make sense then... because it should always be true?

No. Because someone could write an expression to include the nixpkgs using node2nix, or any number of methods of writing a nix expression to make everything 100% declarative.

In such a case, it would be very relevant to remove NPM and GCC, because if Node-RED detects that NPM/GCC are not present at runtime, it disables the internal palette manager.

This option exists for the majority of people, not the few that will express every out-of-nixpkgs npm dependency they want.
