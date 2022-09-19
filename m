From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Mon, 19 Sep 2022 22:31:57 +0000
Message-ID: <191861.rc974739633@nixpkgs.nixlore.dev>
In-Reply-To: <191861.rc973803178@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev> <191861.rc973803178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#discussion_r974739633
X-GitHub-Login: Garmelon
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

But `RandomizedDelaySec` is only 24 hours and doesn't delay the next time the timer is triggered, so the worst case would be `renewInterval` + 24 hours in-between checks (e.g. 8 days for `weekly`)? `FixedRandomDelay` shouldn't change the (average) time between triggers because they're set via `OnCalendar`
