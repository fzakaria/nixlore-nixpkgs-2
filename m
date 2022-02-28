From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 03:02:44 +0000
Message-ID: <162063.rc815551121@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r815551121
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -82,27 +83,67 @@ let
> [...]
> +          // cfg.settings))
> +      ] ++ (map mkConf paths)
> +    );
> +    checkPhase = optionalString cfg.checkConfig ''
> +      # logrotate --debug also checks that users specified in config
> +      # file exist, but we only have sandboxed users here so brown these
> +      # out. according to man page that means su, create and createolddir.
> +      # XXX find a way to use real /etc/passwd and /etc/groups

I don't think it's possible to use the real `/etc/passwd` and `/etc/groups` at build time, especially when `mutableUsers == true`.
