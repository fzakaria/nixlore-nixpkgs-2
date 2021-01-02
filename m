From: "PlushBeaver" <PlushBeaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Sat, 02 Jan 2021 11:19:36 +0000
Message-ID: <108186.rc550871730@nixpkgs.nixlore.dev>
In-Reply-To: <108186.rc550835799@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev> <108186.rc550835799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r550871730
X-GitHub-Login: PlushBeaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  # Passed to make in setup.py.
> +  nativeBuildInputs = [ clang_7 python2 ];
> +
> +  propagatedBuildInputs = [ graphviz matplotlib numpy pandas scipy plotly six ]
> +    ++ lib.optional withCuda [ cudatoolkit ];
> +
> +  # First apply patches, then go to source root; sourceRoot applies too early.
> +  patches = [ ./nix-support.patch ./format.patch ];

Re: all formatting suggestions. I assumed nixfmt would yield a satisfying result. Is there a style guide? I'll follow your suggestions anyway.
