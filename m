From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonRelaxDepsHook: remove version from pkg_name
Date: Fri, 11 Aug 2023 10:53:48 +0000
Message-ID: <248516.rc1291199009@nixpkgs.nixlore.dev>
In-Reply-To: <248516.patch.98de48fc8fc8@nixpkgs.nixlore.dev>
References: <248516@nixpkgs.nixlore.dev> <248516.patch.98de48fc8fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248516#discussion_r1291199009
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
> @@ -78,24 +78,24 @@ pythonRelaxDepsHook() {
> [...]
>      for wheel in "$pkg_name"*".whl"; do
>          @pythonInterpreter@ -m wheel unpack --dest "$unpack_dir" "$wheel"
>          rm -rf "$wheel"
>  
> -        _pythonRelaxDeps "$metadata_file"
> -        _pythonRemoveDeps "$metadata_file"
> +        _pythonRelaxDeps $metadata_file
> +        _pythonRemoveDeps $metadata_file

The removal of quotes here is on purpose since we need to expand the glob from `$metadata_file`.
