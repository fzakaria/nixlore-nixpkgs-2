From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Tue, 13 Jun 2023 17:07:26 +0000
Message-ID: <221318.rc1228449996@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1228255553@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1228255553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1228449996
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -151,13 +162,45 @@ in {
> [...]
> +      extras = mkOption {
> +        type = types.listOf (types.enum (lib.attrNames cfg.package.optional-dependencies));
> +        default = [
> +          "postgres"
> +          "systemd"
> +          "url-preview"
> +          "user-search"
> +        ];

but
```nix
with import <nixpkgs/lib>;
(evalModules {
  modules = [
    {
      options.kek = mkOption {
        type = types.listOf types.str;
        default = [ "a" "b" ];
      };
    }
    {
      kek = [ "c" ];
    }
  ];
}).config.kek
```
evaluates to

`["c"]`
