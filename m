From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onioncircuits: 0.5 -> 0.7
Date: Wed, 10 May 2023 06:00:30 +0000
Message-ID: <230885.rc1189393372@nixpkgs.nixlore.dev>
In-Reply-To: <230885.rc1188788321@nixpkgs.nixlore.dev>
References: <230885@nixpkgs.nixlore.dev> <230885.rc1188788321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230885#discussion_r1189393372
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onioncircuits/default.nix b/pkgs/tools/security/onioncircuits/default.nix
> @@ -1,31 +1,54 @@
> [...]
>      rev = version;
>      sha256 = "13mqif9b9iajpkrl9ijspdnvy82kxhprxd5mw3njk68rcn4z2pcm";
>    };
>  
> -  nativeBuildInputs = [ intltool ];
> -  buildInputs = [ gtk3 gobject-introspection ];
> -  propagatedBuildInputs =  with python3.pkgs; [ stem distutils_extra pygobject3 ];
> +  format = "other";

It's a legacy distutils build, but it uses a source layout that setuptools is unhappy with, which is the current source of trouble with the build. Overriding the phases lets us use distutils directly (until Python drops it in 3.12).
