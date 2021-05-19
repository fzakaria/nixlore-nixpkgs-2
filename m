From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimalIso: remove ruby2.7
Date: Wed, 19 May 2021 13:20:04 +0000
Message-ID: <123502.rc635231172@nixpkgs.nixlore.dev>
In-Reply-To: <123502.patch.88c2c543bf01@nixpkgs.nixlore.dev>
References: <123502@nixpkgs.nixlore.dev> <123502.patch.88c2c543bf01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123502#discussion_r635231172
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -148,7 +148,7 @@ stdenv.mkDerivation {
>        }
>  
>        # Install git-subtree.
> -      make -C contrib/subtree install ${lib.optionalString withManual "USE_ASCIIDOCTOR=1 install-doc"}
> +      make -C contrib/subtree install ${lib.optionalString withManual "USE_ASCIIDOC=1 install-doc"}

Nitpick but I think we should drop `USE_ASCIIDOC` for simplicity (both occurrences). I don't think it has any effect (or am I missing something?):
```console
$ git show --oneline --no-patch HEAD
773e25afc4 (HEAD -> master, tag: v2.30.1) Git 2.30.1
$ git grep USE_ASCIIDOC | grep -v USE_ASCIIDOCTOR
```

Looking at https://github.com/NixOS/nixpkgs/commit/bbf96d898b96ea2d1ff19a09e545499e4f32d8d0 it might also be possible to drop `docbook_xsl_ns` / to simply revert that commit.

Other than that the Git change LGTM.
