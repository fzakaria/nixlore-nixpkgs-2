From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Mon, 19 Sep 2022 00:26:19 +0000
Message-ID: <191861.rc973803178@nixpkgs.nixlore.dev>
In-Reply-To: <191861.patch.fe21184360a6@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev> <191861.patch.fe21184360a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#discussion_r973803178
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/client/default.nix b/nixos/tests/common/acme/client/default.nix
> @@ -9,6 +9,11 @@ in {
>      defaults = {
>        server = "https://${caDomain}/dir";
>        email = "hostmaster@example.test";
> +      # Avoid a random 0-8 minute sleep when testing renewals.
> +      # We are not using LE servers in testing so this is not
> +      # going to impact their load.
> +      # See https://github.com/go-acme/lego/issues/1656
> +      extraLegoRenewFlags = ["-no-random-sleep"];

Since we set `RandomizedDelaySec=24h` It might be best to pass this by default. This way we aren't starting the CLI and holding resources open for a pointless delay. Plus if people manually remove `RandomizedDelaySec` they probably don't want the delay anyways.

Side note: We should probably also set `FixedRandomDelay=true` so that we are renewing on a consistent interval rather than just averaging the right interval. For daily renewals it probably doesn't matter much but if you are doing weekly and get unlucky you may be waiting nearly 2 weeks for the next check.
