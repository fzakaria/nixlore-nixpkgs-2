From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Thu, 11 Mar 2021 23:57:21 +0000
Message-ID: <116005.rc592814472@nixpkgs.nixlore.dev>
In-Reply-To: <116005.patch.838bdbeaf809@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.patch.838bdbeaf809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r592814472
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/paths.patch b/pkgs/development/python-modules/mat2/paths.patch
> @@ -0,0 +1,70 @@
> [...]
> +             ro_bind_args.extend(['--ro-bind', bind_dir, bind_dir])
> +diff --git a/libmat2/exiftool.py b/libmat2/exiftool.py
> +index eb65b2a..6176c15 100644
> +--- a/libmat2/exiftool.py
> ++++ b/libmat2/exiftool.py
> +@@ -72,12 +72,4 @@ class ExiftoolParser(abstract.AbstractParser):
> + 
> + @functools.lru_cache()

This line (`@functools.lru_cache()`) can also be probably removed when the function itself is replaced by `return CONSTANT` stuff. Applies to all these locations which were modified the same way.
