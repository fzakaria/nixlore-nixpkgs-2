From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3:_Add_manpage_symlink_to_fix_=E2=80=98ma?= =?utf-8?q?n_python=E2=80=99?=
Date: Sun, 09 Jan 2022 13:06:34 +0000
Message-ID: <153527.rc780779358@nixpkgs.nixlore.dev>
In-Reply-To: <153527.patch.9c55f23e53d8@nixpkgs.nixlore.dev>
References: <153527@nixpkgs.nixlore.dev> <153527.patch.9c55f23e53d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153527#discussion_r780779358
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -401,6 +404,7 @@ in with passthru; stdenv.mkDerivation {
>      ln -s "$out/bin/python3" "$out/bin/python"
>      ln -s "$out/bin/python3-config" "$out/bin/python-config"
>      ln -s "$out/lib/pkgconfig/python3.pc" "$out/lib/pkgconfig/python.pc"
> +    ln -s "$out/share/man/man1/python3.1.gz" "$out/share/man/man1/python.1.gz"

Maybe use `-sL` here since `python3.1.gz` is also a symlink.
