From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Wed, 05 Oct 2022 19:28:39 +0000
Message-ID: <191861.rc988270906@nixpkgs.nixlore.dev>
In-Reply-To: <191861.patch.fe21184360a6@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev> <191861.patch.fe21184360a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#discussion_r988270906
X-GitHub-Login: winterqt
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

Considering this is removed in the subsequent commit, would it make sense to just not add it in this commit?
