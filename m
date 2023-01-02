From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Mon, 02 Jan 2023 15:31:56 +0000
Message-ID: <208196.rc1060096023@nixpkgs.nixlore.dev>
In-Reply-To: <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1060096023
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh b/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
> @@ -0,0 +1,112 @@
> +#! @bash@/bin/sh
> +mkdir -p @datastorePath@/log
> +chmod -R a+rw @datastorePath@
> +
> +@dockerBin@ network inspect kasm_default_network >/dev/null || @dockerBin@ network create kasm_default_network --subnet @networkSubnet@

It should be done in a better way.
My suggestion is to add a line

`export PATH=@binPath@`

and to add `binPath = lib.makeBinPath [ docker openssl gawk ... ];` to the generator at `kasmweb/default.nix`.

This way those `@program@`s can be removed.
