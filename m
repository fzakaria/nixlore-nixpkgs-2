From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Implement overrideAttrs that composes with buildEnv/withExtensions
Date: Mon, 08 Nov 2021 19:31:20 +0000
Message-ID: <144564.rc745031171@nixpkgs.nixlore.dev>
In-Reply-To: <144564.patch.968d18045263@nixpkgs.nixlore.dev>
References: <144564@nixpkgs.nixlore.dev> <144564.patch.968d18045263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144564#discussion_r745031171
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -37,6 +37,8 @@ with pkgs;
>  
>    cross = callPackage ./cross {};
>  
> +  php = recurseIntoAttrs (callPackages ./php {});

What's the benefit of having the tests in `pkgs/test/default.nix` instead of in `nixos/tests/php/`? In the latter one we expose it in the attribute `php.tests` - which also would make the tests run for each PHP version.

This attribute is also usually built by ofborg.
