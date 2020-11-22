From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 21:09:13 +0000
Message-ID: <89572.rc528404758@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528404758
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -106,62 +88,150 @@ in
> [...]
> +      path = mkIf cfg.settings.remote-control.control-enable [ pkgs.openssl ];
> +
> +      preStart = ''
> +        ${optionalString cfg.enableRootTrustAnchor ''
> +          ${cfg.package}/bin/unbound-anchor -a ${rootTrustAnchorFile} || echo "Root anchor updated!"
> +        ''}
> +        ${optionalString cfg.settings.remote-control.control-enable ''
> +          ${cfg.package}/bin/unbound-control-setup -d ${cfg.stateDir}

Can you add another test case that verifies that this does indeed work? I think otherwise we cover most of the options in the test and only this piece is missing.
