From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Sat, 25 Dec 2021 20:37:41 +0000
Message-ID: <149731.rc775168423@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765358699@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765358699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r775168423
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +            continue
> +
> +        if foundDependency := findDependency(dep, fileArch, fileOsabi):
> +            rpath.append(foundDependency)
> +            print("    {} -> found: {}".format(dep, foundDependency))
> +        else:
> +            print("    {} -> not found!".format(dep))
> +            yield dep

done :-). My global was not really global, and usign global (the keyword) is ugly and error prone.
