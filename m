From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Mon, 19 Sep 2022 23:02:32 +0000
Message-ID: <191861.rc974752792@nixpkgs.nixlore.dev>
In-Reply-To: <191861.rc973803178@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev> <191861.rc973803178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#discussion_r974752792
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

Ah right. It can add at most 24h between triggers (last one rolls a 0h and the next one rolls a 23h59min). But I think it still makes sense to do `FixedRandomDelay` so that the time between is fairly consistent.
