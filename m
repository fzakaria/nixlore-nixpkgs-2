From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Mon, 03 Jul 2023 18:34:32 +0000
Message-ID: <237651.rc1251182669@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1251144053@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1251144053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1251182669
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/wrapper.sh b/pkgs/tools/games/slipstream/wrapper.sh
> @@ -0,0 +1,11 @@
> +#!/bin/sh

> makeWrapper is almost the same as `makeShellWrapper`.

*almost* being the operative word. `makeShellWrapper` has [`--run`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L23) that accepts arbitrary shell snippets to execute before the application is started and could be used, but if you don't want to do that then `substitute` is a common alternative (though we'd suggest to use the `runtimeShell` package)
