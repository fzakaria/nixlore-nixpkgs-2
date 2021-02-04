From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Thu, 04 Feb 2021 15:34:35 +0000
Message-ID: <109711.rc570320361@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc568079660@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc568079660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r570320361
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,365 @@
> [...]
> +
> +    appKeyFile = mkOption {
> +      default = "/run/keys/bookstack-appkey";
> +      description = ''
> +        A file containing the AppKey.
> +        Used for encryption where needed. Can be generated with `head -c 32 /dev/urandom| base64` and must be prefixed with <literal>base64:</literal>.
> +      '';
> +      type = types.str;

Changed it to a path and also changed default to example, that way the user can't forget to set it.
