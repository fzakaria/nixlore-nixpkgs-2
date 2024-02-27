From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 10:49:43 +0000
Message-ID: <200941.rc1504030369@nixpkgs.nixlore.dev>
In-Reply-To: <200941.patch.d17d3cf1dd21@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev> <200941.patch.d17d3cf1dd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#discussion_r1504030369
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keyoxide-web.nix b/nixos/modules/services/web-apps/keyoxide-web.nix
> @@ -0,0 +1,139 @@
> [...]
> +      default = "keyoxide-web";
> +      description = mdDoc "The user as which to run Keyoxide-web.";
> +    };
> +    group = mkOption {
> +      type = types.str;
> +      default = "keyoxide-web";
> +      description = mdDoc "The group as which to run Keyoxide-web.";
> +    };

Could we drop this and use `DynamicUser = true` in the service configuration instead? Is there a reason to hardcode a user id/group id?
