From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:30:28 +0000
Message-ID: <221109.rc1138182209@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.d31dfbfd13ce@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.d31dfbfd13ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138182209
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -2,14 +2,14 @@
> [...]
> +      eval = (import (pkgs.path + "/nixos/lib") {}).evalSystemConfiguration {
> +        modules = [
> +          { _modules.args.baseModules = lib.mkForce [ ../module.nix ];
>          ];
> -        modules = [];
>        };
>      in pkgs.nixosOptionsDoc {
>        options = eval.options;

Since docs for `../module.nix` don't seem to depend on `baseModules`, it appears that this example should reference `lib.nixos.evalModules`?
