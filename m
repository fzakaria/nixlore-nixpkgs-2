From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Fri, 18 Sep 2020 21:18:53 +0000
Message-ID: <91291.rc491195445@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc491073224@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc491073224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r491195445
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

They are issues with the packaging. As this is a relatively complex package, I thought it would be nice to write down them publicly instead of letting someone stumble over them and wonder. Also, reviewers are informed about me submitting this despite the issues. Normally I wouldn't submit anything which segfaults, but in this case I consider this a minor issue. At least they serve as a reminder for me try to resolve them (1 and 2) when I package the next release. Then, there is the link to the relevant discoure thread.

Do you think these notes are irrelevant to nixpkgs or should be just outsourced? Then they would be either a GH issues or private.
