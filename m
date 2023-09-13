From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Wed, 13 Sep 2023 14:25:02 +0000
Message-ID: <243137.rc1324600034@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1271607655@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1271607655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1324600034
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bootcommander/default.nix b/pkgs/development/embedded/bootcommander/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchgit, cmake, libopenblt }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "bootcommander";
> +  version = "011500";

> Is this really necessary?

Yes, the `version` attribute should reflect the actual version. Tools such as repology rely on it. There are [many cases like this one](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22rev+%3D%22+replaceStrings&type=code).

> Since we already know that it will break

It will break... in 10 major versions, which won't happen any time soon. You can make it more robust by conditionally adding that zero if you'd like to.

> Moreover will automatic updates handled by ryantm support this?

I think so. It can get notified by repology (or you can write an update script) and the revision will be derived from the version.
