From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix libgit2 dependency
Date: Sun, 07 Nov 2021 20:09:18 +0000
Message-ID: <144851.rc744309514@nixpkgs.nixlore.dev>
In-Reply-To: <144851.patch.dfe107b23cbb@nixpkgs.nixlore.dev>
References: <144851@nixpkgs.nixlore.dev> <144851.patch.dfe107b23cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144851#discussion_r744309514
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -1,7 +1,7 @@
>  { lib, fetchFromGitLab, fetchFromGitHub, buildGoModule, ruby
>  , bundlerEnv, pkg-config
> -# libgit2 + dependencies
> -, libgit2, openssl, zlib, pcre, http-parser }:
> +# libgit2 (git2go only supports v1.1.x) + dependencies
> +, libgit2_1_1, openssl, zlib, pcre, http-parser }:

Can you do `gitaly = callPackage [...] { libgit2 = libgit2_1_1; };` in all-packages.nix instead?
That way the override can be removed without even changing the expression.
