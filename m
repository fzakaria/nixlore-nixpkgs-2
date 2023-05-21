From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Sun, 21 May 2023 14:35:12 +0000
Message-ID: <206477.rc1199778050@nixpkgs.nixlore.dev>
In-Reply-To: <206477.patch.dd23a1203c9c@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.patch.dd23a1203c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1199778050
X-GitHub-Login: RaitoBezarius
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

> leading to these packages failing to build with a sandbox on Darwin.

We have sandbox on Darwin, now?!
