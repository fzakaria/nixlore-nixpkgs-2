From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Sat, 25 Jun 2022 16:32:15 +0000
Message-ID: <178869.rc906701400@nixpkgs.nixlore.dev>
In-Reply-To: <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r906701400
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -177,16 +180,22 @@ stdenv.mkDerivation rec {
> [...]
> +      ocaml-curly = useThisCurl ocamlPackages.curly;
> +      pycurl = useThisCurl python3.pkgs.pycurl;
> +      php-curl = useThisCurl phpExtensions.curl;
> +      # error: attribute 'override' missing
>        # Additional checking with support http3 protocol.
> -      inherit (nixosTests) nginx-http3;
> +      # nginx-http3 = useThisCurl nixosTests.nginx-http3;
> +      nginx-http3 = nixosTests.nginx-http3;

In the future (#176557), `nixosTests.nginx-http3.extend { defaults = { /* NixOS module */ }; }`

(fyi)
