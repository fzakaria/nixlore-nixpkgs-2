From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Fri, 10 Dec 2021 23:26:03 +0000
Message-ID: <149731.rc767041805@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765358699@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765358699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r767041805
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

I used a global in the end. emphasis is on testing ATM. I also struggle with type annotations. What is the right way to check/enforce them ?
