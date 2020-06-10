From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Wed, 10 Jun 2020 19:15:39 +0000
Message-ID: <89493.rc438352148@nixpkgs.nixlore.dev>
In-Reply-To: <89493.rc435589340@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.rc435589340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r438352148
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "wait-for-it";

@jtojnar I think the solution depends on the situation. Quite a few packages end up in Nixpkgs before upstream have ever made a versioned release. If the upstream then makes a release 1.0 we'd typically want to track that but then it is unfortunate to have, for example, `foo-2020-06-10-unstable` since 2020-06-10-unstable > 1.0 using version comparison. Then `nix-env --upgrade` would silently leave the old "unstable" version as-is. If instead the package name changes from `foo-unstable` to `foo` perhaps you'd at least get an error?

If the intent is to swap the package over to a stable version if one ever appears then perhaps some thing like `foo-0.0.0-nix20200610` would be more suitable? And `foo-unstable-2020-06-10` could then be reserved for packages really intended to forever track the unstable branch of foo.
