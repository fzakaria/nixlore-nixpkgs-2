From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Wed, 22 Feb 2023 22:39:54 +0000
Message-ID: <217536.rc1115051772@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1113498080@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1113498080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1115051772
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -267,6 +271,15 @@ in
>        '';
>      };
>  
> +    enableReload = mkOption {
> +      default = false;

I added a note about the admin API in the description & in the release notes. I’m not sure about enabling this option by default because of the case of the `grace_period` setting mentioned by @IndeedNotJames, which could in theory delay the reload indefinitely.

Should we enable it by default, the mention of the `grace_period` setting should be in the release notes (maybe in the backwards incompatibilities section?).
