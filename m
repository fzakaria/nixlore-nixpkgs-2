From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gprbuild: fix rpath only when targeting darwin
Date: Wed, 10 May 2023 13:35:38 +0000
Message-ID: <230847.rc1189923486@nixpkgs.nixlore.dev>
In-Reply-To: <230847.patch.9118e20c874c@nixpkgs.nixlore.dev>
References: <230847@nixpkgs.nixlore.dev> <230847.patch.9118e20c874c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230847#discussion_r1189923486
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gprbuild/gpr-project-darwin-rpath-hook.sh b/pkgs/development/tools/build-managers/gprbuild/gpr-project-darwin-rpath-hook.sh
> @@ -0,0 +1,10 @@
> +fixDarwinRpath() {
> +    for f in $(find $out -type f -executable); do
> +        install_name_tool -id $f $f || true
> +        for rpath in $(otool -L $f | grep rpath | awk '{print $1}'); do
> +            install_name_tool -change $rpath $out/lib/$(basename $rpath) $f || true

It' probably sensible to use `${!outputLib}` instead of `$out` here in case the package we are building has a separate lib output.
