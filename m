From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.39.0
Date: Wed, 17 Mar 2021 21:12:19 +0000
Message-ID: <115253.rc596386087@nixpkgs.nixlore.dev>
In-Reply-To: <115253.rc588910942@nixpkgs.nixlore.dev>
References: <115253@nixpkgs.nixlore.dev> <115253.rc588910942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115253#discussion_r596386087
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -24,9 +24,9 @@ stdenv.mkDerivation (rec {
> [...]
>  
>    ponygbenchmark = fetchurl {
> -    url = "https://github.com/google/benchmark/archive/v1.5.0.tar.gz";
> -    sha256 = "06i2cr4rj126m1zfz0x1rbxv1mw1l7a11mzal5kqk56cdrdicsiw";
> -    name = "v1.5.0.tar.gz";
> +    url = "https://github.com/google/benchmark/archive/v1.5.2.tar.gz";
> +    sha256 = "033hgsc76bcii1gwd8hdc7z1iqdnggk4f8cq0hzh98dsjsvxmjyw";
> +    name = "v1.5.2.tar.gz";

Can you elaborate what parametrized means/how it looks like?

Also, I don't see how `fetchFromGitHub` improves things. Currently, `postUnpack` unpacks gbenchmark's source archive. `fetchFromGitHub` only provides a tree though, not an archive. The `tar` invocation could be changed to a `cp` of course. But then `postPatch` will fail, because it tries to patch shebangs, but the gbenchmark source has read-only permissions, as it's copied from nix store. That means we would need to fiddle around with permissions.
