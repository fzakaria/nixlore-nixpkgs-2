From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Wed, 23 Sep 2020 10:25:10 +0000
Message-ID: <91291.rc493420364@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc491073224@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc491073224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r493420364
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openlp/BUGS b/pkgs/applications/misc/openlp/BUGS
> @@ -0,0 +1,8 @@
> +1. checks must be disabled because they are lacking the qt env.
> +   (see ./lib.nix and https://discourse.nixos.org/t/qt-plugin-path-unset-in-test-phase/)
> +1. segfault on exit. Not a real problem, according to debug log, everything
> +   shuts down correctly. Maybe related to https://forums.openlp.org/discussion/3620/crash-on-exit.
> +   Plan: Wait for OpenLP-3, since it is already in alpha 2
> +   (2020-06-22; news: https://openlp.org/blog/)
> +1. {my,postgre}sql and jenkins are disabled, because probably almost no one uses it and I
> +   (jorsn) didn't test it. If someone needs support, please contact me.

Ok: I moved the bugs into a `meta.bugs` attr and moved meta into `lib.nix`, so that people using `nix edit` land directly in the source file.
