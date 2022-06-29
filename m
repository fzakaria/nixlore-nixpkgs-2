From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Wed, 29 Jun 2022 05:49:13 +0000
Message-ID: <179500.rc909220863@nixpkgs.nixlore.dev>
In-Reply-To: <179500.patch.08af75839643@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.patch.08af75839643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r909220863
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gf";
> +  version = "2+${builtins.substring 0 7 revision}";
> +
> +  src = fetchgit {
> +    url = "https://github.com/nakst/gf.git";
> +    rev = "${revision}";
> +    sha256 = "1b9iggz50l9aksblg1lj64daf2l5kjnkixdw8qjjblp63xz668r7";

I think you were working on a different cached version. This sha doesn't match the checkout.
```
error: hash mismatch in fixed-output derivation '/nix/store/a1sgn19j9w6k37ydf835il48vfiq7r05-gf-e0d6d2f.drv':
         specified: sha256-JyNjfh/m0iUlRrz1OK2chQqnGjGShkeXnipRUP57Ma0=
            got:    sha256-OCo84IgQlkvZrkpYj22ppTecwWXQBsVJxooFazmx1AU=
```
