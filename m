From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Wed, 04 Jan 2023 00:11:24 +0000
Message-ID: <198963.rc1061048271@nixpkgs.nixlore.dev>
In-Reply-To: <198963.rc1057897125@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.rc1057897125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1061048271
X-GitHub-Login: SuperSandro2000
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

If we are patching this in preBuild, which is totally fine, we should add a short comment why it is not already done in postPatch
