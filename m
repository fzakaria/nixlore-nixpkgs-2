From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Wed, 23 Aug 2023 16:42:49 +0000
Message-ID: <247367.rc1303287277@nixpkgs.nixlore.dev>
In-Reply-To: <247367.patch.eee877117500@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.patch.eee877117500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1303287277
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expandvars/default.nix b/pkgs/development/python-modules/expandvars/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ag54IeVf8atE+MoItQ0rLQHAdqm8l52pQEZ8t/EFxWU=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +  ];

Since this is only a build-time dependency, can we make this:
```
nativeBuildInputs = [
  setuptools
  wheel
];
```
I added `wheel` as a future-proofing measure (since I'm working on making that explicit, since not all builds require it).

Maybe it's worth submitting a PR upstream to change its build system in pyproject.toml to poetry-core, since the rest of it uses poetry too.
