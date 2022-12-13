From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citations: init at 0.5.1
Date: Tue, 13 Dec 2022 17:00:54 +0000
Message-ID: <202605.rc1047449074@nixpkgs.nixlore.dev>
In-Reply-To: <202605.patch.9cea14567fc6@nixpkgs.nixlore.dev>
References: <202605@nixpkgs.nixlore.dev> <202605.patch.9cea14567fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202605#discussion_r1047449074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/citations/default.nix b/pkgs/applications/misc/citations/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ++ lib.optional stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Foundation
> +  ];
> +
> +  doCheck = true;
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = citations;

It might be nicer to use the [`finalAttrs.finalPackage` expression](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes) so that this works even when overridden.
