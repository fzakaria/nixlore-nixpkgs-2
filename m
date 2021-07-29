From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taplo: init
Date: Thu, 29 Jul 2021 09:41:42 +0000
Message-ID: <131909.rc678994905@nixpkgs.nixlore.dev>
In-Reply-To: <131909.r717886837@nixpkgs.nixlore.dev>
References: <131909@nixpkgs.nixlore.dev> <131909.r717886837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131909#discussion_r678994905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/taplo/lsp.nix b/pkgs/development/tools/taplo/lsp.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoSha256 = "0ak70cwxcviv86b4zrcgqaxhdm6fxsji03mnacvp4pwlwv84ikkc";
> +
> +  # excludes test_tcp since it fails
> +  cargoTestFlags = [ "test_stdio" ];
> +
> +  nativeBuildInputs = lib.optional stdenv.isLinux pkg-config;
> +
> +  buildInputs = lib.optional stdenv.isLinux openssl;

Do you know if it build on darwin?
