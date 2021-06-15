From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cowsay: init
Date: Tue, 15 Jun 2021 10:05:00 +0000
Message-ID: <126876.rc651643227@nixpkgs.nixlore.dev>
In-Reply-To: <126876.patch.897c2bf4991b@nixpkgs.nixlore.dev>
References: <126876@nixpkgs.nixlore.dev> <126876.patch.897c2bf4991b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126876#discussion_r651643227
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/cowsay.nix b/nixos/modules/programs/cowsay.nix
> @@ -0,0 +1,97 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment = {
> +      systemPackages = with pkgs; [
> +        (writeShellScriptBin "cowsay" ''
> +          export COWPATH="/etc/cows:${cfg.package}/share/cows"

There's no need to use `/etc/cows`. Just use a path in the Nix store.
