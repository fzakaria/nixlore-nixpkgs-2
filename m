From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Wed, 05 Oct 2022 08:33:02 +0000
Message-ID: <193216.rc987668241@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc986774674@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc986774674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r987668241
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.nix b/nixos/modules/services/blockchain/nimbus/beacon-node.nix
> @@ -0,0 +1,236 @@
> [...]
> +        package = mkOption {
> +          type = types.package;
> +          default = pkgs.nimbus;
> +          defaultText = literalExpression "pkgs.nimbus";
> +          description = mdDoc "Package to use as Go Ethereum node.";
> +        };
> +
> +        service = {

Yes, because validator files need o have static permissions.
