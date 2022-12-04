From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sun, 04 Dec 2022 00:55:56 +0000
Message-ID: <197222.rc1038890844@nixpkgs.nixlore.dev>
In-Reply-To: <197222.rc1038790049@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev> <197222.rc1038790049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#discussion_r1038890844
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    # those paths point to the Nix store, which no longer contains the test
> +    # data. This patch hardcodes the data path to point to the source directory.
> +    ./test-data-path.patch
> +  ];
> +
> +  # buildPythonPackage invokes setup.py directly, but MIP does not provide one
> +  postPatch = ''
> +    cat > setup.py << EOF

Have you tried: `format = "pyproject"`? see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
