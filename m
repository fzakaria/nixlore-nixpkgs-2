From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Wed, 11 May 2022 10:03:05 +0000
Message-ID: <158793.rc870114692@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc861759229@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc861759229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r870114692
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,68 @@
> [...]
> +          KeyD Package to use
> +        '';
> +      };
> +
> +      configuration = mkOption {
> +        type = types.attrsOf (types.submodule ({ config, options, ... }: {
> +          options = {
> +            text = mkOption {

Is there any point to allowing multiple configuration files? That sounds like an implementation detail to me...

Additionally, is there any way we can accept a `nix` attribute set for the actual configuration?
