From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Sat, 10 Apr 2021 16:03:39 +0000
Message-ID: <102060.rc611062050@nixpkgs.nixlore.dev>
In-Reply-To: <102060.rc514482546@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.rc514482546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r611062050
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  #
> +  #[tool.poetry.dev-dependencies]
> +  #pylint = "^2.4"
> +  #rope = "^0.14.0"
> +  #isort = "^4.3"
> +
> +  checkInputs = [ pytest ];
> +  nativeBuildInputs = [ black jinja2 inkscape imagemagick round ];

From what I can tell during testing and by digging into the project structure, the only runtime dependency is `graphviz`. 

I am testing with `nix-shell --pure -I nixpkgs=./ -p python3 python3Packages.diagrams python3Packages.graphviz` (from my local nixpkgs clone).

The build procedure goes through the list of providers, some get special processing like AWS:
1. [autogen.sh preprocessing AWS provider resources](https://github.com/mingrammer/diagrams/blob/master/autogen.sh#L45)
2. [calls resource script](https://github.com/mingrammer/diagrams/blob/master/scripts/resource.py#L157)
3. [calls round program](https://github.com/mingrammer/diagrams/blob/master/config.py#L22)

Then the [generate script](https://github.com/mingrammer/diagrams/blob/master/scripts/generate.py#L5) is [run for all providers](https://github.com/mingrammer/diagrams/blob/master/autogen.sh#L52).

* black could possibly be removed. It runs last after code generation; [see ref](https://github.com/mingrammer/diagrams/blob/master/autogen.sh#L61). My arguments for keeping are that I struggled to patch it out, and also it looks nicer if someone browses the code.
* jinja2 is build time, used to generate code. There are not any uses at runtime that I saw. I grepped 'jinja' and [saw one instance in python code](https://github.com/mingrammer/diagrams/blob/master/scripts/generate.py#L5).
