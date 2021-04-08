From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: 7.0.1 -> 7.1
Date: Thu, 08 Apr 2021 20:47:16 +0000
Message-ID: <118851.rc610090929@nixpkgs.nixlore.dev>
In-Reply-To: <118851.patch.28a324f7b8fb@nixpkgs.nixlore.dev>
References: <118851@nixpkgs.nixlore.dev> <118851.patch.28a324f7b8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118851#discussion_r610090929
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc/default.nix b/pkgs/development/python-modules/pyobjc/default.nix
> @@ -1,22 +1,475 @@
> [...]
> +
> +    sourceRoot = "${src.name}/${name}";
> +    propagatedBuildInputs = deps ++ lib.optional (!skipCoreDep) modules.pyobjc-core;
> +    buildInputs = frameworkInputs ++ buildInputs ++ [ libobjc frameworks.Foundation ];
> +
> +    # Tests for -core don't run, and then the other tests don't work anyway.
> +    doCheck = false;
> +    #pythonImportsCheck = [ pythonModuleName ];

I need to uncomment this before this is merged, whoops(!)
