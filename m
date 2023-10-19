From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Thu, 19 Oct 2023 14:56:51 +0000
Message-ID: <255715.rc1365693284@nixpkgs.nixlore.dev>
In-Reply-To: <255715.patch.8e18ff0c2418@nixpkgs.nixlore.dev>
References: <255715@nixpkgs.nixlore.dev> <255715.patch.8e18ff0c2418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715#discussion_r1365693284
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lanraragi.nix b/nixos/modules/services/web-apps/lanraragi.nix
> @@ -0,0 +1,97 @@
> [...]
> +        description = lib.mdDoc "User account under which LANraragi runs.";
> +      };
> +
> +      group = lib.mkOption {
> +        type = lib.types.str;
> +        default = "lanraragi";
> +        description = lib.mdDoc "Group account under which LANraragi runs.";
> +      };

I know this tends to break things for complex services, but have you looked into using `DynamicUser`? If it doesn't break things, it's oftentimes a better option.
