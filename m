From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Mon, 27 Jul 2020 01:29:40 +0000
Message-ID: <93777.rc460603727@nixpkgs.nixlore.dev>
In-Reply-To: <93777.rc460572234@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.rc460572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460603727
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
> @@ -0,0 +1,33 @@
> [...]
> +    enable = lib.mkEnableOption "Enable matrix-corporal";
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.matrix-corporal;
> +    };
> +
> +    settings = lib.mkOption {

Depends what you need out of the file. That might be a good fit, or `type = with types; attrsOf (oneOf [ bool int str ]);`. Or better yet take a look at https://github.com/NixOS/nixpkgs/pull/75584.
