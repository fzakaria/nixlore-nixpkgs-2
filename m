From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trurl: 0.4 -> 0.6, add manpage, add passthru.tests.version
Date: Tue, 18 Apr 2023 11:52:38 +0000
Message-ID: <226699.rc1169917869@nixpkgs.nixlore.dev>
In-Reply-To: <226699.rc1169419786@nixpkgs.nixlore.dev>
References: <226699@nixpkgs.nixlore.dev> <226699.rc1169419786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226699#discussion_r1169917869
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
> @@ -1,27 +1,40 @@
> [...]
> +  checkInputs = [ python3 ];
>    checkTarget = "test";
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    # Remove wrong, hardcoded version in manpage
> +    # https://github.com/curl/trurl/commit/49601415f9fd59b146893c98e47cdd89ebfd070f
> +    substituteInPlace trurl.1 --replace "trurl 0.4" trurl

Since I noticed the `installManPage` bit is not needed anyway (as that is already done by the `make install` step), I've decided to move this to prePatch as well, like the `version.h` fixup.

Hopefully that is okay, but happy to change it if the convention says otherwise.
