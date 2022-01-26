From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 18:19:11 +0000
Message-ID: <156776.rc792919216@nixpkgs.nixlore.dev>
In-Reply-To: <156776.rc792464416@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.rc792464416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r792919216
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -163,6 +158,17 @@ let
> [...]
> +      substituteInPlace $bin/bin/c_rehash --replace ${buildPackages.perl}/bin/perl "/usr/bin/env perl"
> +      substituteInPlace $bin/bin/c_rehash --replace ${perl}/bin/perl "/usr/bin/env perl"
> +
> +      # Check to make sure the bin output doesn't depend on perl
> +      if grep -r '${buildPackages.perl}' $bin; then
> +        echo "Found an erroneous dependency on perl in bin output ^^^" >&2
> +        exit 1
> +      fi

> It's not quite a copy-paste because this one concerns the `bin` output rather than the main output.

Even more reason to look into that, so that the difference is either highlighted or that the windows version might be outdated and should be using $bin as well.

> I looked into `disallowedReferences` and it seems like it only works on main outputs. So I could use it on the first check, but then I'd still need a grep for the second check, which I think would be more confusing than the current code.

This test shows that's not true:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "test";

  outputs = [ "out" "foo" "bar" ];
  buildCommand = ''
    mkdir -p "$out" "$foo" "$bar"
    echo "${perl}" > "$bar/baz"
  '';

  disallowedReferences = [ perl ];
}
```
Fails with
```
error: output '/nix/store/gfsy34z2ikkj5hchdngi969qwmy574kr-test-bar' is not allowed to refer to the following paths:
         /nix/store/1xjwb0bd02n1y621mjqani68kh6n6gig-perl-5.34.0
```
