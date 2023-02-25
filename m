From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3{8,9}: fix sitePackages
Date: Sat, 25 Feb 2023 18:44:30 +0000
Message-ID: <217558.rc1117961846@nixpkgs.nixlore.dev>
In-Reply-To: <217558.rc1117957047@nixpkgs.nixlore.dev>
References: <217558@nixpkgs.nixlore.dev> <217558.rc1117957047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217558#discussion_r1117961846
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
> @@ -122,7 +123,7 @@ in with passthru; stdenv.mkDerivation rec {
>      ln -s $out/${executable}-c/lib-python/${if isPy3k then "3" else pythonVersion} $out/lib/${libPrefix}
>  
>      # Include a sitecustomize.py file
> -    cp ${../sitecustomize.py} $out/lib/${libPrefix}/${sitePackages}/sitecustomize.py
> +    cp ${../sitecustomize.py} $out/${if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"}/sitecustomize.py

I don't think that's possible in this context/how `sitePackages` is used throughout the tree?
