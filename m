From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: init at 2.0.0b5
Date: Sun, 21 Aug 2022 23:58:43 +0000
Message-ID: <187533.rc950921490@nixpkgs.nixlore.dev>
In-Reply-To: <187533.rc950774182@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev> <187533.rc950774182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533#discussion_r950921490
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ] ++ lib.optional (pythonOlder "3.7") [
> +    dataclasses
> +  ];
> +
> +  passthru.optional-dependencies.compiler = [
> +    black
> +    jinja2
> +    isort

Theses are formatters that betterproto uses to format the generated python code. They are required. Tests fail without them.
