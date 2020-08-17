From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Duplicity fix b2 backend
Date: Mon, 17 Aug 2020 20:55:40 +0000
Message-ID: <95714.rc471770165@nixpkgs.nixlore.dev>
In-Reply-To: <95714.patch.1a22ed49e5e6@nixpkgs.nixlore.dev>
References: <95714@nixpkgs.nixlore.dev> <95714.patch.1a22ed49e5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95714#discussion_r471770165
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0g527qdda105r5g9yjh4lxzlmz34m2bdz8dydqqy09igdsmiyi9j";
> +  };
> +
> +  nativebuildInputs = [ setuptools_scm ];
> +  propagatedBuildInputs = [ requests arrow logfury tqdm ];
> +
> +  # requires unpackaged dependencies like liccheck
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
