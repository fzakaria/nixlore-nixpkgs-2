From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: darwin: disable hanging test completion
Date: Fri, 08 Oct 2021 21:22:45 +0000
Message-ID: <140970.rc725307941@nixpkgs.nixlore.dev>
In-Reply-To: <140970.patch.1dc5f5d3c7ce@nixpkgs.nixlore.dev>
References: <140970@nixpkgs.nixlore.dev> <140970.patch.1dc5f5d3c7ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140970#discussion_r725307941
X-GitHub-Login: primeos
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

Since this doesn't affect Linux (AFAIK) we might want to only disable the test on Darwin (or am I missing something?):
```suggestion
'' + lib.optionalString stdenv.isDarwin ''
    # hangs for ever (as of 2.33.0)
    disable_test t9902-completion
```
