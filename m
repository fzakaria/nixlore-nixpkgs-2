From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mediawiki: make apache2 optional
Date: Sun, 30 Apr 2023 16:13:04 +0000
Message-ID: <227990.rc1181256895@nixpkgs.nixlore.dev>
In-Reply-To: <227990.rc1181177716@nixpkgs.nixlore.dev>
References: <227990@nixpkgs.nixlore.dev> <227990.rc1181177716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227990#discussion_r1181256895
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -241,6 +285,12 @@ in
>          '';
>        };
>  
> +      webserver = mkOption {
> +        type = types.enum [ "apache" "none" ];

What I meant is that you currently doing the following matches:

- 4x `if (cfg.webserver == "httpd")`
- 5x `if (cfg.webserver == "apache")`

The `httpd` case should probably mean `apache` iiuc.
