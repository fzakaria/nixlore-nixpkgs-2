From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Sat, 02 Jul 2022 12:31:31 +0000
Message-ID: <178869.rc912358235@nixpkgs.nixlore.dev>
In-Reply-To: <178869.rc910452838@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.rc910452838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r912358235
X-GitHub-Login: Artturin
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

i pulled the fix here for now, will drop before merge
