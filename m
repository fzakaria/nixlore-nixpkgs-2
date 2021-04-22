From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 22 Apr 2021 16:24:51 +0000
Message-ID: <89572.rc618555637@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r618555637
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -4,51 +4,28 @@ with lib;
> [...]
> -  rootTrustAnchorFile = "${stateDir}/root.key";
> -
> -  trustAnchor = optionalString cfg.enableRootTrustAnchor
> -    "auto-trust-anchor-file: ${rootTrustAnchorFile}";
> -
> -  confFile = pkgs.writeText "unbound.conf" ''
> -    server:
> -      ip-freebind: yes

You removed this option which was vital for the startup to work. I am pretty sure that I had commented on that in my original commit that introduced this option. You can dig through the git history if you need more context.
