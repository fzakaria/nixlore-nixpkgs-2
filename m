From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.4.2 -> 14.5.0
Date: Mon, 29 Nov 2021 21:11:04 +0000
Message-ID: <147848.rc758738216@nixpkgs.nixlore.dev>
In-Reply-To: <147848.rc758711466@nixpkgs.nixlore.dev>
References: <147848@nixpkgs.nixlore.dev> <147848.rc758711466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147848#discussion_r758738216
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
> @@ -4,6 +4,18 @@
>  , libgit2, openssl, zlib, pcre, http-parser }:
>  
>  let
> +  # git2go 32.0.5 does not support libgit2 1.2.0 or 1.3.0.

Well, 1.3.0 resulted in a runtime error, see https://github.com/NixOS/nixpkgs/pull/147848#issuecomment-981628530, 1.2.0 resulted in a link error because `git_remote_name_is_valid` is not exported in libgit2 1.2.0, but git2go needs it.
The specific commit hash was taken from the vendor/libgit2 submodule in the git2go git repo.
The whole thing is a bit too complicated to put in a comment, but it should be fixed once gitaly updates to git2go 33.x, which fully supports libgit2 1.3.0.

Generally git2go depends on a specific version of libgit2, and I think the GitLab maintainers are well aware of this.
