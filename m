From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some NixOS tests
Date: Fri, 17 Jun 2022 10:31:14 +0000
Message-ID: <178005.rc899992769@nixpkgs.nixlore.dev>
In-Reply-To: <178005.rc899991825@nixpkgs.nixlore.dev>
References: <178005@nixpkgs.nixlore.dev> <178005.rc899991825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178005#discussion_r899992769
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -578,7 +578,7 @@ in {
>                webserver.wait_for_unit(f"acme-finished-{test_domain}.target")
>                wait_for_server()
>                check_connection(client, test_domain)
> -              rc, _ = client.execute(
> +              rc, _s = client.execute(

It is defined twice though. `_` doesn't seem to get special treatment.
