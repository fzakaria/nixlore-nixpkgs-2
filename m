From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add (aws) s3 as media backend for Mastodon
Date: Mon, 19 Dec 2022 01:19:16 +0000
Message-ID: <202901.rc1051711933@nixpkgs.nixlore.dev>
In-Reply-To: <202901@nixpkgs.nixlore.dev>
References: <202901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202901#discussion_r1051711933
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -403,6 +409,44 @@ in {
> [...]
>  
> +      aws = {
> +        SecretAccessKeyFile = lib.mkOption {
> +          description = lib.mdDoc ''
> +            Path to file containing the SecretAccessKeyFile.
> +          '';
> +          default = "/var/lib/mastodon/secrets/mastodon-secret-access-key";
> +          example = "/run/keys/mastodon-smtp-password";

There isn't and can't be an option to auto-generate this file, so having a default is not useful. The example is also still smtp.

I would delete the default and update the example.
