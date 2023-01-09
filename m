From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 06:39:03 +0000
Message-ID: <209725.rc1064317760@nixpkgs.nixlore.dev>
In-Reply-To: <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064317760
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> [...]
> +      default = "www-data";
> +    };
> +    useACMEHost = mkOption {
> +      type = types.nullOr types.str;
> +      description = mdDoc "Add the cookbook domain to this domain's certificate's list";
> +      default = null;
> +    };
> +    config = {

this is fine if no further settings exist and are unlikely to appear. to be future-proof it would be nice to rename this to `settings` though (per [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)) and give it a free-form type matching its config file (as mentioned above).

since you're in control of the application code that's your decision. :)
