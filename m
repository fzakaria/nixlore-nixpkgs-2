From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 08:39:09 +0000
Message-ID: <149731.rc765547406@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765345152@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765345152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765547406
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +        cachedPaths.add(lib)
> +
> +        for (root, dirs, files) in os.walk(lib):
> +            used = False
> +            for file in files:
> +                if ".so" not in file:
> +                    continue
> +

Makes sense, with a switch for the non recursive glob at times.
