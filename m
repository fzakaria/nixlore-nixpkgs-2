From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 13:58:24 +0000
Message-ID: <152055.rc779564345@nixpkgs.nixlore.dev>
In-Reply-To: <152055.rc779484722@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.rc779484722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r779564345
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, lib
> +, rustPlatform
> +, IOKit
> +, Security
> +, AppKit
> +, openssl
> +, pkg-config
> +, rustfmt

Let me add those.

I tried to run the checkphase. But on darwin, it fails with a missing framework that doesn't exist on nixos. So we won't be able to run the checkphase ever on darwin (most probably). I left the checkphase on linux to run in case someone can test. If you find out missing dependencies for the checkphase (most probably rocksdb for example) just let me know and I can add those to the checkInputs. If we find that in the end we still can't run the tests, we can always leave the checkphase to false.
