From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox-syncserver: init
Date: Thu, 11 Aug 2022 19:16:29 +0000
Message-ID: <176835.rc943846337@nixpkgs.nixlore.dev>
In-Reply-To: <176835.patch.bd1978e91177@nixpkgs.nixlore.dev>
References: <176835@nixpkgs.nixlore.dev> <176835.patch.bd1978e91177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176835#discussion_r943846337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -0,0 +1,339 @@
> [...]
> +      fxa_email_domain = "api.accounts.firefox.com";
> +      fxa_oauth_server_url = "https://oauth.accounts.firefox.com/v1";
> +      run_migrations = true;
> +    } // lib.optionalAttrs cfg.singleNode.enable {
> +      # single-node mode is likely to be used on small instances with small
> +      # capacity. the default value (0.1) can only ever release capacity when
> +      # accounts are remove if the total capacity is 10 or larger to begin
> +      # with.

```suggestion
      # Single-node mode is likely to be used on small instances with little
      # capacity. The default value (0.1) can only ever release capacity when
      # accounts are removed if the total capacity is 10 or larger to begin
      # with.
```
