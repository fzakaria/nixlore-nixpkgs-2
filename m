From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: add session type
Date: Fri, 15 Oct 2021 13:19:59 +0000
Message-ID: <141760.rc729812482@nixpkgs.nixlore.dev>
In-Reply-To: <141760.patch.43cba712a20e@nixpkgs.nixlore.dev>
References: <141760@nixpkgs.nixlore.dev> <141760.patch.43cba712a20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141760#discussion_r729812482
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -216,6 +216,7 @@ in
>        };
>  
>        session = mkOption {
> +        type = with types; listOf attrs;

this would probably be better as a `listOf (submodule {...})` with all the documented attributes, or maybe even and `attrsOf` because having multiple session types with the same name does seem like it could cause some confusion
