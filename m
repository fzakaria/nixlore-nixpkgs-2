From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 30 Sep 2022 20:41:50 +0000
Message-ID: <192548.rc984935612@nixpkgs.nixlore.dev>
In-Reply-To: <192548@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r984935612
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -203,6 +203,7 @@ buildPythonPackage rec {
>      done
>  
>      cd src
> +    export CPPFLAGS+=" -DUSE_GASMAN=1"

I added this hacky workaround to fix item 1 from https://trac.sagemath.org/ticket/34391#comment:2. This is not needed in GAP 4.12.1 because it defaults to GASMAN, and there's also https://github.com/gap-system/gap/pull/5080 for pkgconfig support.
