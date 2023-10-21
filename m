From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Sat, 21 Oct 2023 23:51:39 +0000
Message-ID: <257225.rc1367812854@nixpkgs.nixlore.dev>
In-Reply-To: <257225.patch.99a06ca66a29@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev> <257225.patch.99a06ca66a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#discussion_r1367812854
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/ejabberd/default.nix b/pkgs/servers/xmpp/ejabberd/default.nix
> @@ -70,7 +71,7 @@ in stdenv.mkDerivation rec {
>  
>      outputHashAlgo = "sha256";
>      outputHashMode = "recursive";
> -    outputHash = "sha256-Lj4YSPOiiJQ6uN4cAR+1s/eVSfoIsuvWR7gGkVYrOfc=";
> +    outputHash = "sha256-v/0lK+7Pt0F33ZU2mQIoUH9JHHeL5WdtbxiRIjqq0QM=";

This hash is not reproducible because of the typo here https://github.com/NixOS/nixpkgs/blob/95645f522d389f1c6db6026c20ea6f3e901c1aba/pkgs/servers/xmpp/ejabberd/default.nix#L62

Try to replace `.got` with `.git`, and test locally that the `.got` file doesn't actually exist with for example `if test -e deps/.got; then echo it exists; exit 1; fi`
