From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Thu, 08 Oct 2020 16:56:12 +0000
Message-ID: <98983.rc501870805@nixpkgs.nixlore.dev>
In-Reply-To: <98983.rc495670607@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev> <98983.rc495670607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#discussion_r501870805
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
> @@ -64,11 +67,19 @@ buildBazelPackage rec {
>        sed -e '/^FILE:@bazel_gazelle_go_repository_tools.*/d' -i $bazelOut/external/\@*.marker
>      '';
>  
> -    sha256 = "1m7fmb03lirffxx04ck73bn5zwaji7zdwhlqq8s1c6pgp755d3vi";
> +    sha256 = if stdenv.isDarwin then "0h6hmm8kkkwk0q8idlbfr50iplmrm2g7dsy6f5k2hilp8xmfssmw" else "1b6252cz26qwc5nvd34ld3fr908bz55w136x9y27yx39z5ynnbb8";

Pretty sure this is not gonna work if anybody ever has to build this fixed output instead of downloading it from the cache, but I don’t have enough stakes in this game to invest time fixing it :)
