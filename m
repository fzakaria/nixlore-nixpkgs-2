From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: avoid building under /tmp on darwin
Date: Fri, 14 Apr 2023 11:38:16 +0000
Message-ID: <226033.rc1166726821@nixpkgs.nixlore.dev>
In-Reply-To: <226033.rc1166718596@nixpkgs.nixlore.dev>
References: <226033@nixpkgs.nixlore.dev> <226033.rc1166718596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226033#discussion_r1166726821
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/drop-build-tree.sh b/pkgs/build-support/setup-hooks/drop-build-tree.sh
> @@ -0,0 +1,5 @@
> +postPhases+=" removeBuildDir"
> +
> +removeBuildDir() {
> +    rm -rf $out/.build

There is an implicit contract on the path `$out/.build` between the two hooks (and there's no reference to `keepBuildTree` treewide), so IMO they'd better be located in the same `.sh`.
