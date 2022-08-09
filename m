From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Tue, 09 Aug 2022 20:44:23 +0000
Message-ID: <185738.rc941785933@nixpkgs.nixlore.dev>
In-Reply-To: <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r941785933
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    dataDir = mkOption {
> +      default = "/var/lib/writefreely";
> +      type = types.str;
> +      description = "WriteFreely data directory.";
> +    };
> +
> +    settings = lib.mkOption {

It would be great if there is a plan to support a `secretFile` that can be loaded into `LoadCredential` and merge with the final INI file to avoid secrets in the Nix store, but that's okay if it's not in your scope.
