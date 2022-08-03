From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 03 Aug 2022 14:12:34 +0000
Message-ID: <162484.rc936717467@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc884258618@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc884258618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r936717467
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      type = lib.types.str;
> +      default = "/var/lib/keter";
> +      description = ''Mutable state folder for keter. In here the bundles get extracted,
> +                      logs get written and the app's work folder is set to'';
> +    };
> +    keterPackage = lib.mkOption {
> +      type = lib.types.package;
> +      default = null;

What does it do when you set it to `pkgs.haskellPackges.keter`? (And, if it works, also set defaultText ([example](https://github.com/nixos/nixpkgs/blob/3939c4bb8caf6458d1f4b2f1bacc221503d12afa/nixos/modules/config/users-groups.nix#L174)))
