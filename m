From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcov: 38 -> 41
Date: Wed, 15 Mar 2023 08:51:34 +0000
Message-ID: <220464.rc1136716865@nixpkgs.nixlore.dev>
In-Reply-To: <220464.rc1136208366@nixpkgs.nixlore.dev>
References: <220464@nixpkgs.nixlore.dev> <220464.rc1136208366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220464#discussion_r1136716865
X-GitHub-Login: tricktron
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

Done
