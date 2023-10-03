From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Tue, 03 Oct 2023 07:44:07 +0000
Message-ID: <254405.rc1343645871@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1343645871
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,152 @@ in
> [...]
> +      (mkIf cfg.flake.setNixPath {
> +        environment.etc."nix/inputs/nixpkgs".source = mkDefault cfg.flake.source;
> +        nix.nixPath = mkDefault [ "nixpkgs=/etc/nix/inputs/nixpkgs" ];
> +      })
> +      (mkIf cfg.flake.setFlakeRegistry {
> +        nix.registry.nixpkgs.to = mkDefault {
> +          type = "path";
> +          path = cfg.flake.source;

```suggestion
          path = lib.cleanSource cfg.flake.source;
```

Maybe have to do this if the user is using a local mutable input which includes dirs like `.git`, otherwise the copied repo will be massive. but I think there will possibly be a additional copy because of this which could be bad.
