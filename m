From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sun, 01 Nov 2020 09:30:52 +0000
Message-ID: <102235.rc515592581@nixpkgs.nixlore.dev>
In-Reply-To: <102235.rc515534693@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev> <102235.rc515534693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#discussion_r515592581
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/getkey/default.nix b/pkgs/development/python-modules/getkey/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ng0ihfagh9g8hral0bq5nhjlp3csqghyv3z8b7ylkdkqc1cgiv8";
> +  };
> +
> +  # disable coverage, because we don't care and python-coveralls is not in nixpkgs
> +  postPatch = ''
> +    sed -e '/python-coveralls/d' -e '/pytest-cov/d' -i setup.py

substituteInPlace does not have and equivalent for the d operator of sed. Anyway if nothing is substituted, it will not build, and anyway², getkey is not maintained so I doubt this will become problematic in the future.
