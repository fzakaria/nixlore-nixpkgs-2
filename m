From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Mon, 28 Sep 2020 03:23:30 +0000
Message-ID: <98983.rc495670607@nixpkgs.nixlore.dev>
In-Reply-To: <98983.patch.71f908c625e4@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev> <98983.patch.71f908c625e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#discussion_r495670607
X-GitHub-Login: uri-canva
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

This makes me think there is some non-deterministic dependency, probably some native files from protobuf being built.
