From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: darwin: disable hanging test completion
Date: Fri, 08 Oct 2021 23:05:16 +0000
Message-ID: <140970.rc725368362@nixpkgs.nixlore.dev>
In-Reply-To: <140970.rc725307941@nixpkgs.nixlore.dev>
References: <140970@nixpkgs.nixlore.dev> <140970.rc725307941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140970#discussion_r725368362
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -333,6 +333,8 @@ stdenv.mkDerivation {
>      # XXX: Some tests added in 2.24.0 fail.
>      # Please try to re-enable on the next release.
>      disable_test t7816-grep-binary-pattern
> +    # hangs for ever (as of 2.33.0)
> +    disable_test t9902-completion

It's just cut off in the github diff but all these disabled tests are darwin-only. Note the ofborg rebuild-linux: 0 tag
