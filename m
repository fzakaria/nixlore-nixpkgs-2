From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some NixOS tests
Date: Fri, 17 Jun 2022 10:29:51 +0000
Message-ID: <178005.rc899991825@nixpkgs.nixlore.dev>
In-Reply-To: <178005.patch.152736d39eee@nixpkgs.nixlore.dev>
References: <178005@nixpkgs.nixlore.dev> <178005.patch.152736d39eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178005#discussion_r899991825
X-GitHub-Login: tfc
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

why this change? i do not understand what it does as the variable isn't used
