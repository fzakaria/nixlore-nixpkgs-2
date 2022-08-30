From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Tue, 30 Aug 2022 23:22:41 +0000
Message-ID: <187507.rc959011287@nixpkgs.nixlore.dev>
In-Reply-To: <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r959011287
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
> @@ -0,0 +1,64 @@
> [...]
> +  gamescope = pkgs.gamescope.override {
> +    extraWrapperArgs = optional (cfg.args != [ ])
> +      ''--add-flags "${toString cfg.args}"''
> +    ++ builtins.attrValues (mapAttrs (var: val: "--set-default ${var} ${val}") cfg.env);
> +  };
> +in
> +{
> +  options.programs.gamescope = {

Can you add a `package` option? That should allow for overriding the `gamescope` derivation this module uses more easily.
