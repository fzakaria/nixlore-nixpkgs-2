From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] javacc: 7.0.10 -> 7.0.12
Date: Mon, 22 Aug 2022 14:36:26 +0000
Message-ID: <187867.rc951520462@nixpkgs.nixlore.dev>
In-Reply-To: <187867.patch.ed5a893d8986@nixpkgs.nixlore.dev>
References: <187867@nixpkgs.nixlore.dev> <187867.patch.ed5a893d8986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187867#discussion_r951520462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/javacc/default.nix b/pkgs/development/tools/parsing/javacc/default.nix
> @@ -21,8 +21,16 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/target
>      mv scripts $out/bin
>      mv target/javacc.jar $out/target/
> +    find -L "$out/bin" -type f -executable -print0 \
> +      | while IFS= read -r -d ''' file; do

This would also wrap the bat files which we should probably just rm. Also does this cause double wrapping?
