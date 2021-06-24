From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 24 Jun 2021 09:59:07 +0000
Message-ID: <127948.rc657806807@nixpkgs.nixlore.dev>
In-Reply-To: <127948.patch.c454c6855ee7@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev> <127948.patch.c454c6855ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#discussion_r657806807
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -1,22 +1,29 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0sa2lpb7n6xqfknwld9rzm4bnb6qcd0ja1n63cnc5v8wdzr8q7kh";
> +    sha256 = "105jybjf5s0k6003qzfxchzsfcpsxip180bh3mdmi74d464d0h8g";
>    };
>  
>    strictDeps = true;
>    nativeBuildInputs = [ makeWrapper clang chez ];
> -  buildInputs = [ chez ];

We remove chez as a runtime dependency, but the wrapper further below does depend on chez:

`--set-default CHEZ "${chez}/bin/scheme"`

Does this work? I know idris binaries are kind of weird wrt the expected existence of chez; do we know the consequences of removing it from buildInput? (I.e., what happens if chez is not separately available or gets garbage collected?)
