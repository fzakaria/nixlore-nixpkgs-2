From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Thu, 30 Jun 2022 18:44:28 +0000
Message-ID: <178869.rc911347795@nixpkgs.nixlore.dev>
In-Reply-To: <178869.rc910452838@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.rc910452838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r911347795
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -177,16 +182,23 @@ stdenv.mkDerivation rec {
> [...]
> +      ocaml-curly = useThisCurl ocamlPackages.curly;
> +      pycurl = useThisCurl python3.pkgs.pycurl;
> +      php-curl = useThisCurl phpExtensions.curl;
> +      # error: attribute 'override' missing
>        # Additional checking with support http3 protocol.
> -      inherit (nixosTests) nginx-http3;
> +      # nginx-http3 = useThisCurl nixosTests.nginx-http3;
> +      nginx-http3 = nixosTests.nginx-http3;

This error fixed in this PR - https://github.com/NixOS/nixpkgs/pull/179055/files#diff-36ed05d3c94024e5ae75789f5251f068d8da25c1a60f2e83adc43e80835a9a7d
