From: "G3zz" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/darwin-builder: add disk space options
Date: Wed, 05 Apr 2023 11:25:36 +0000
Message-ID: <224480.rc1158381597@nixpkgs.nixlore.dev>
In-Reply-To: <224480.rc1157404237@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev> <224480.rc1157404237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480#discussion_r1158381597
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,74 @@ builders-use-substitutes = true
> [...]
> +      system = linuxSystem;
> +      configuration = {
> +        imports = [
> +          "${nixpkgs}/nixos/modules/profiles/macos-builder.nix"
> +        ];
> +        virtualisation.host.pkgs = pkgs;
> +      };
> +    };

I just tried this and it causes an error because the system.nixos.revision parameter gets set to self.rev by the `nixpkgs` flake. I think either we have to revert back to the original ,or if we want to use the flake inputs, adding a new `darwin-builder.system.nixos.revision` option, or  change to `system.nixos.revision = mkForce null`. What are your thoughts?
