From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 17 Dec 2022 23:05:30 +0000
Message-ID: <205636.rc1051495119@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051495119
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,221 @@
> [...]
> +
> +      successHttpResponseCode = mkOption {
> +        type = types.nullOr types.ints.positive;
> +        default = null;
> +        description = mdDoc "This specifies the HTTP status code to be returned upon a successful hook call.";
> +      };
> +
> +      # TODO: add other options from https://github.com/adnanh/webhook/blob/master/docs/Hook-Definition.md

Why not adopting a `freeformType`-style options to let people define everything they want without you needing to type everything?
