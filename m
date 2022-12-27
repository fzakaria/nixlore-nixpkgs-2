From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 27 Dec 2022 23:12:31 +0000
Message-ID: <198963.rc1057969606@nixpkgs.nixlore.dev>
In-Reply-To: <198963.rc1057897125@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.rc1057897125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1057969606
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  postPatch = ''
> +    for file in `find -name Makefile -type f`; do
> +      substituteInPlace $file --replace "/usr/bin/env " ""
> +    done
> +
> +    substituteInPlace lang/types/Makefile \
> +      --replace "unset GOCACHE && " ""
> +    patchShebangs misc/header.sh

> terribly sorry for the back and for on this one, see #208036 for full context, and I will try to ensure that everything works before requesting more reviews.

it looks like we cannot use `preBuild` and something else; would you prefer that I use only `preBuild` or two other hooks, say `postPatch` and `postConfigure`?
