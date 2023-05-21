From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Sun, 21 May 2023 15:02:17 +0000
Message-ID: <206477.rc1199782229@nixpkgs.nixlore.dev>
In-Reply-To: <206477.rc1199778050@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.rc1199778050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1199782229
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/node-npm-build-npm-package-logic-node16.patch b/pkgs/development/web/nodejs/node-npm-build-npm-package-logic-node16.patch
> @@ -0,0 +1,95 @@
> +This patch is based off of npm tag v8.19.4.
> +
> +This introduces fixes for 4 issues:
> +
> +1. When node-gyp is included as a dependency in a project, any scripts that run it will not use the copy included in Node. This is problematic because we patch node-gyp to work without xcbuild on Darwin, leading to these packages failing to build with a sandbox on Darwin.

Well, something like that. We've had it a while, but it's jank and a lot of packages get an error like `sandbox-exec: pattern serialization length 70491 exceeds maximum (65535)` with it

Also Apple has deprecated the mechanism it uses with no real replacement (though it does still otherwise work just fine)
