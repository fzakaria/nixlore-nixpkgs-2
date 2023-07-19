From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 19 Jul 2023 06:27:40 +0000
Message-ID: <240329.rc1267595539@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1267595539
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "${pname}";
> +    # Using the commit hash because upstream does not have releases. https://github.com/justfoolingaround/animdl/issues/277
> +    rev = "fd3277fb919c4b5e7ef42daba0bd001695a9c124";
> +    hash = "sha256-pgtrStorkIJJ3oIGgRjNWYwcQ5jUC8IS5iI9CyDJkzE=";
> +  };
> +  format = "pyproject";
> +  nativeBuildInputs = [ poetry-core cssselect ];
> +  propagatedBuildInputs = [ anchor-kr anitopy click httpx lxml packaging pkginfo pyyaml pycryptodomex regex rich tqdm yarl ];

```suggestion
  version = "1.7.17";
  format = "pyproject";

  src = fetchFromGitHub {
    owner = "justfoolingaround";
    repo = "${pname}";
    # Using the commit hash because upstream does not have releases. https://github.com/justfoolingaround/animdl/issues/277
    rev = "fd3277fb919c4b5e7ef42daba0bd001695a9c124";
    hash = "sha256-pgtrStorkIJJ3oIGgRjNWYwcQ5jUC8IS5iI9CyDJkzE=";
  };

  nativeBuildInputs = [
    poetry-core
    cssselect
  ];

  propagatedBuildInputs = [
    anchor-kr
    anitopy
    click
    httpx
    lxml
    packaging
    pkginfo
    pyyaml
    pycryptodomex
    regex
    rich
    tqdm
    yarl
  ];
```

just some formatting nitpicks
