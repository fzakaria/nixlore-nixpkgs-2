From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Mon, 26 Jul 2021 19:16:20 +0000
Message-ID: <131255.rc676876216@nixpkgs.nixlore.dev>
In-Reply-To: <131255.patch.534dbcb28f65@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev> <131255.patch.534dbcb28f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#discussion_r676876216
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -0,0 +1,282 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.config.hmacKey != "";
> +        message = "services.nitter.config.hmacKey needs to be set to a random secure value.";
> +      }

Since all values manipulated by nix are world readable in the store, I think it would be better to
* have `preStart` on the systemd service that generates a secret key in `/var/lib/nitter/hmac` if it does not already exists
* the nix-generated config file contains `@hmac@` instead of the secret
* prestart copies the generated config from the store to /var/lib/nitter/config, replaces `@hmac@` in this config by the actual secret with the content of /var/lib/nitter/hmac
* starts nitter with config /var/lib/nitter/confg
