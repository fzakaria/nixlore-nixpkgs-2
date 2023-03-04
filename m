From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 04 Mar 2023 23:09:22 +0000
Message-ID: <216245.rc1125571234@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1125512706@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1125512706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1125571234
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +        `services.linux-enable-ir-emitter` for enabling the IR emitter support.
> +      '');
> +
> +      package = mkPackageOptionMD pkgs "howdy" { };
> +
> +      settings = mkOption {
> +        type = settingsType.type;
> +        default = import ./config.nix;

nope, that won't work. the default value really has to be set in the module body, not in the option default :(
