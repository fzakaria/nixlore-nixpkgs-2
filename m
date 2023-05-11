From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: update, fix failing build
Date: Thu, 11 May 2023 20:53:57 +0000
Message-ID: <231177.rc1191679716@nixpkgs.nixlore.dev>
In-Reply-To: <231177.patch.8788d838f1f8@nixpkgs.nixlore.dev>
References: <231177@nixpkgs.nixlore.dev> <231177.patch.8788d838f1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231177#discussion_r1191679716
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -9,28 +9,36 @@
> [...]
> -  nativeBuildInputs = [ python3.pkgs.setuptools-scm sdcc ];
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools-scm
> +    sdcc
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "amaranth"

I'm currently unsure how to deal with the `@ git` dependency in glasgow's `pyproject.toml`. Previously I used a patch, but `pythonRelaxDeps` seems more correct. However it fails at

```
Processing ./glasgow-0.1.dev1679+g406e06f-py3-none-any.whl
Collecting amaranth@ git+https://github.com/amaranth-lang/amaranth.git
  Cloning https://github.com/amaranth-lang/amaranth.git to /build/pip-install-28piocyy/amaranth_71904239a7994c978a4d3e532b8fb114
  ERROR: Error [Errno 2] No such file or directory: 'git' while executing command git version
ERROR: Cannot find command 'git' - do you have 'git' installed and in your PATH?
```

Rather than actually relaxing the dependency to the amaranth python3 package included as a nativeBuildInput.
