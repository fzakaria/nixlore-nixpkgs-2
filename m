From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 17 Dec 2022 18:08:36 +0000
Message-ID: <205636.rc1051437919@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1045327368@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1045327368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051437919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +        default = defaultUser;
> +        description = mdDoc ''
> +          Webhook will be run under this group (group will be created if it doesn't exist. This can be your group name).
> +        '';
> +      };
> +      ip = mkOption {
> +        type = types.str;
> +        default = "0.0.0.0";

Added an `openFirewall` option in https://github.com/NixOS/nixpkgs/pull/205636/commits/c5501723ef2ab062bccc7cdb8ecd433fc549434b

It'll be up to the user to decide whether they want to reverse proxy it or not
