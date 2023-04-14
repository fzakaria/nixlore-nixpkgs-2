From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: avoid building under /tmp on darwin
Date: Fri, 14 Apr 2023 11:34:43 +0000
Message-ID: <226033.rc1166724188@nixpkgs.nixlore.dev>
In-Reply-To: <226033.rc1166718596@nixpkgs.nixlore.dev>
References: <226033@nixpkgs.nixlore.dev> <226033.rc1166718596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226033#discussion_r1166724188
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/drop-build-tree.sh b/pkgs/build-support/setup-hooks/drop-build-tree.sh
> @@ -0,0 +1,5 @@
> +postPhases+=" removeBuildDir"
> +
> +removeBuildDir() {
> +    rm -rf $out/.build

I guess it should not...? `dropBuildTree` means to cancel the effect of  `keepBuildTree` on packages not depending on `$NIX_BUILD_TOP`.
