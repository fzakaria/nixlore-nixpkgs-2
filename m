From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Fri, 13 Nov 2020 19:10:45 +0000
Message-ID: <97028.rc523168355@nixpkgs.nixlore.dev>
In-Reply-To: <97028.patch.302cbf171c9e@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.patch.302cbf171c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r523168355
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub, cmake, makeWrapper, boost, libpng, libjpeg, zlib
> +, openssl, libwebp, catch }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "arc_unpacker";
> +  version = "unstable-2019-01-28";

Is there a reason to use this over the latest stable upstream release? If so, please open an upstream issue (politely) asking what they think about a new release. I think that's part of good open source etiquette, since it may happen that upstream gets bug reports from NixOS users that use an unstable version for some reason -- so there should be a good reason for that, and they should be aware of it.

If you decide to stick with the unstable version and open such an issue, please link it in a comment on the `version` attribute.
