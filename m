From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: Handle codeload.github.com tarballs
Date: Wed, 30 Dec 2020 17:33:57 +0000
Message-ID: <107979.rc550271488@nixpkgs.nixlore.dev>
In-Reply-To: <107979.patch.32c9918ba67a@nixpkgs.nixlore.dev>
References: <107979@nixpkgs.nixlore.dev> <107979.patch.32c9918ba67a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107979#discussion_r550271488
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
> @@ -7,9 +7,16 @@ const path = require('path')
> [...]
> -  if (url.startsWith('git+')) {
> +
> +  // Yarn generates `codeload.github.com` tarball URLs, where the final
> +  // path component (file name) is the git hash. See #111.
> +  // See also https://github.com/yarnpkg/yarn/blob/989a7406/src/resolvers/exotics/github-resolver.js#L24-L26
> +  let isCodeloadGitTarballUrl =
> +    url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
> +  if (url.startsWith('git+') || isCodeloadGitTarballUrl) {

Note this differs from https://github.com/nix-community/yarn2nix/pull/130/files by a lacking newline, we probably want to have it look exactly the same to be able to port patches easily until that code duplicaiton is resolved.
