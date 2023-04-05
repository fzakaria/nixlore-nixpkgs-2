From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Wed, 05 Apr 2023 01:35:53 +0000
Message-ID: <206477.rc1157923183@nixpkgs.nixlore.dev>
In-Reply-To: <206477.rc1125735805@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.rc1125735805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1157923183
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm.patch b/pkgs/build-support/node/build-npm-package/hooks/npm.patch
> @@ -0,0 +1,97 @@
> +This patch is based off of npm tag v8.19.2.
> +
> +This introduces fixes for 4 issues:
> +
> +1. When node-gyp is included as a dependency in a project, any scripts that run it will use the copy included in Node. This is problematic because we patch node-gyp to work without xcbuild on Darwin, leading to these packagages failing to build with a sandbox on Darwin.

Nice catch! I even missed that one (and I guess my neovim didn't highlight the misspelling? Maybe it doesn't run it on patch frontmatter)
