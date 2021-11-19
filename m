From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keen4: Fix ShellCheck lints
Date: Fri, 19 Nov 2021 23:36:45 +0000
Message-ID: <146610.rc753592281@nixpkgs.nixlore.dev>
In-Reply-To: <146610.rc753162037@nixpkgs.nixlore.dev>
References: <146610@nixpkgs.nixlore.dev> <146610.rc753162037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146610#discussion_r753592281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keen4/builder.sh b/pkgs/games/keen4/builder.sh
> @@ -1,10 +1,15 @@
> -source $stdenv/setup

It makes it actually harder to convert because all the ${NAME} needs to be replaced back or nix interprets them as variables.

Also doing "${NAME}" in bash when not using variable substitution is equal to "$NAME" and the later is preferred to save on special characters and increase the readability of the code.

Also converted this to phases in #146713.
