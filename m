From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Sun, 06 Nov 2022 18:50:21 +0000
Message-ID: <199851.rc1014875768@nixpkgs.nixlore.dev>
In-Reply-To: <199851.patch.54011581497d@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev> <199851.patch.54011581497d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#discussion_r1014875768
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
> @@ -0,0 +1,290 @@
> [...]
> +        lispSystems = b.attrNames sourceToSystems.${mySrcDrv}.systems;
> +      });
> +
> +  # If a single src derivation specifies multiple lisp systems, you can use this
> +  # helper to define them.
> +  lispMultiDerivation = args: a.mapAttrs (name: system:
> +    let
> +      namearg = a.optionalAttrs (! a.hasAttrByPath ["lispSystems"] system) { lispSystem = name; };

is there no `builtins.elem` equivalent for attrsets?
