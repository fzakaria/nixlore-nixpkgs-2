From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs-{16,18,19}_x: backport `npm pack` fixes from npm v9
Date: Fri, 09 Dec 2022 12:48:00 +0000
Message-ID: <205208.rc1044422234@nixpkgs.nixlore.dev>
In-Reply-To: <205208.rc1044418798@nixpkgs.nixlore.dev>
References: <205208@nixpkgs.nixlore.dev> <205208.rc1044418798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205208#discussion_r1044422234
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/npm-patches.nix b/pkgs/development/web/nodejs/npm-patches.nix
> @@ -0,0 +1,23 @@
> [...]
> +  (fetchpatch {
> +    name = "libnpmpack-obey-ignore-scripts.patch";
> +    url = "https://github.com/npm/cli/commit/a990c3c9a0e67f0a8b6454213675e159fe49432d.patch";
> +    hash = "sha256-PTp2o64CqsEJz5/1yaW6DGBy95/1QqRfyX7PHm4pzN4=";
> +    extraPrefix = "deps/npm/";
> +    stripLen = 1;
> +    includes = [ "deps/npm/workspaces/libnpmpack/lib/index.js" ];
> +  })

This is what I get for submitting without building 😖 will fix, sorry, thanks!
