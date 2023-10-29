From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sun, 29 Oct 2023 00:58:52 +0000
Message-ID: <122608.rc1375342785@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1375342785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/default.nix b/pkgs/build-support/flatten-references-graph/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    ${helpers.lint}/bin/lint
> +    ${helpers.unittest}/bin/unittest
> +  '';

```suggestion
  helpers = callPackage ./helpers.nix { };
in
python3Packages.buildPythonApplication {
  pname = "flatten-references-graph";
  version = "0.1.0";

  # Note: this uses only ./src/.gitignore
  src = nix-gitignore.gitignoreSource [ ] ./src;

  propagatedBuildInputs = with python3Packages; [
    python-igraph
    toolz
  ];

  doCheck = true;

  checkPhase = ''
    ${helpers.unittest}/bin/unittest
  '';
```
we never want to run linters to make sure the build does not suddenly fail because of some whitespace change
