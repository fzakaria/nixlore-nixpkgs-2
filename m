From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Fri, 29 Nov 2024 22:16:09 +0000
Message-ID: <122608.rc1863962720@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc1846083445@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc1846083445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1863962720
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flattenReferencesGraph/package.nix b/pkgs/by-name/fl/flattenReferencesGraph/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +in
> +pythonPackages.buildPythonApplication {
> +  version = "0.1.0";
> +  pname = "flatten-references-graph";
> +
> +  # Note: this uses only ./src/.gitignore
> +  src = nix-gitignore.gitignoreSource [ ] ./src;

looks like this change is causing a [ci check](https://github.com/NixOS/nixpkgs/actions/runs/12091053669/job/33718955875?pr=122608) to fail with:

```
- pkgs/by-name/fl/flattenReferencesGraph: File package.nix at line 18 contains the path expression "./src/__pycache__" which cannot be resolved: No such file or directory (os error 2).
```

I guess I can just use a union there, and if any new entries are added to src, the author will need to remember to add them to the union
