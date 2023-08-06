From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screentest: init at unstable-2021-05-10
Date: Sun, 06 Aug 2023 21:21:12 +0000
Message-ID: <244757.rc1285263476@nixpkgs.nixlore.dev>
In-Reply-To: <244757.rc1277941510@nixpkgs.nixlore.dev>
References: <244757@nixpkgs.nixlore.dev> <244757.rc1277941510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244757#discussion_r1285263476
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/screentest/default.nix b/pkgs/applications/graphics/screentest/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, automake
> +, intltool
> +, libtool
> +, pkg-config
> +, gtk2
> +}:
> +
> +stdenv.mkDerivation rec {

ah, i hadn't noticed the removal of `rec`, interesting

note that this `rec` is due to `nix-init`, if this is the preferred approach, maybe it should be implemented there

the manual still shows `rec`,
nixpkgs has 49166 occurrences of `mkDerivation` , but "only" 646 of `mkDerivation (finalAttrs:`
and i'm not a fan of having to carry open parenthesis context throughout a full package definition

i'm not going to make this suggested change because it's not an approach i'm familiar with
which is to say, as i'm listed as the maintainer and this is not how i would write the package even after being informed of this option, i prefer to the style i'm used to reading
same with `meta = with lib;`
\</curmudgeon>
