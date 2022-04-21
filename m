From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Thu, 21 Apr 2022 09:35:37 +0000
Message-ID: <121015.rc854986018@nixpkgs.nixlore.dev>
In-Reply-To: <121015@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r854986018
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -1,9 +1,11 @@
> -# This setup hook causes the fixup phase to rewrite all script
> -# interpreter file names (`#!  /path') to paths found in $PATH.  E.g.,
> -# /bin/sh will be rewritten to /nix/store/<hash>-some-bash/bin/sh.
> -# /usr/bin/env gets special treatment so that ".../bin/env python" is
> -# rewritten to /nix/store/<hash>/bin/python.  Interpreters that are
> -# already in the store are left untouched.
> +# This setup hook patches installed scripts to add Nix store paths to their

Changes in this file are causing a mass rebuild, so we can't merge this directly into master.
Rebasing without notifying everyone is tricky, so I'd just do it in a separate PR.

Could you reference the manual instead? That way it won't go out of sync again.
