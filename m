From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Wed, 21 Jun 2023 19:07:38 +0000
Message-ID: <235798.rc1237512721@nixpkgs.nixlore.dev>
In-Reply-To: <235798.rc1235978521@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.rc1235978521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1237512721
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "fugashi";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-VDqRhJiNDbKFE284EAUS0d5T9cl8kgyHjh+r/HjjDY8=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [ cython mecab setuptools-scm ];

The library is a cython wrapper around mecab, it doesn't seem to be used at runtime.
I've tried moving mecab to buildInputs but the resulting builds fail.
