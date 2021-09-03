From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 03 Sep 2021 18:07:39 +0000
Message-ID: <135934.rc702082069@nixpkgs.nixlore.dev>
In-Reply-To: <135934.rc700929900@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.rc700929900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r702082069
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cargoPatches = [
> +    # Remove test from compilation targets:
> +    # they add time to an already long compilation and some fail out-of-the-box.
> +    ./no_tests.patch
> +  ];
> +
> +  # Use system openssl.
> +  OPENSSL_NO_VENDOR = 1;

I won't be able to test this.
I will set the `platforms = [ "x86_64-linux" ];`, and let macOS support come in a subsequent PR.
