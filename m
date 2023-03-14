From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcov: 38 -> 41
Date: Tue, 14 Mar 2023 21:09:48 +0000
Message-ID: <220464.rc1136208366@nixpkgs.nixlore.dev>
In-Reply-To: <220464.patch.b4c990dbe818@nixpkgs.nixlore.dev>
References: <220464@nixpkgs.nixlore.dev> <220464.patch.b4c990dbe818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220464#discussion_r1136208366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/kcov/default.nix b/pkgs/development/tools/analysis/kcov/default.nix
> @@ -46,25 +35,25 @@ let
> [...]
> +        works-on-rust = runCommandCC "works-on-rust" { } ''
>            set -ex
>            cat - > a.rs <<EOF
>            fn main() {}
>            EOF
>            # Put gcc in the path so that `cc` is found
> -          PATH=${gcc}/bin:$PATH ${rustc}/bin/rustc a.rs -o a.out
> +          ${rustc}/bin/rustc a.rs -o a.out

Please move to nativeBuildInputs
