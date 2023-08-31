From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: remove broken include/python3.X/python3.Xm symlink
Date: Thu, 31 Aug 2023 23:53:38 +0000
Message-ID: <244162.rc1312394188@nixpkgs.nixlore.dev>
In-Reply-To: <244162.patch.28c0cd5b1731@nixpkgs.nixlore.dev>
References: <244162@nixpkgs.nixlore.dev> <244162.patch.28c0cd5b1731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244162#discussion_r1312394188
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -458,6 +456,9 @@ in with passthru; stdenv.mkDerivation {
>      # This allows build Python to import host Python's sysconfigdata
>      mkdir -p "$out/${sitePackages}"
>      ln -s "$out/lib/${libPrefix}/"_sysconfigdata*.py "$out/${sitePackages}/"
> +    '' + lib.optionalString (pythonOlder "3.8") ''

moved to the end
