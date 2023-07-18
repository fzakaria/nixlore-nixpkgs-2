From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3:_Add_manpage_symlink_to_fix_=E2=80=98ma?= =?utf-8?q?n_python=E2=80=99?=
Date: Tue, 18 Jul 2023 13:42:40 +0000
Message-ID: <153527.rc1266796720@nixpkgs.nixlore.dev>
In-Reply-To: <153527.rc780782808@nixpkgs.nixlore.dev>
References: <153527@nixpkgs.nixlore.dev> <153527.rc780782808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153527#discussion_r1266796720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -389,7 +389,10 @@ in with passthru; stdenv.mkDerivation {
>      done
>      touch $out/lib/${libPrefix}/test/__init__.py
>  
> -    ln -s "$out/include/${executable}m" "$out/include/${executable}"
> +    # This is gone in Python ≥ 3.8
> +    if [ -e "$out/include/${executable}m" ]; then

I am not sure what you mean. passthru.executable seems to be correct to me.
