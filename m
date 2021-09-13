From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.black: allow setuptools_scm-6.3.0
Date: Mon, 13 Sep 2021 18:39:00 +0000
Message-ID: <137617.rc707588522@nixpkgs.nixlore.dev>
In-Reply-To: <137617.patch.590c962ae1d8@nixpkgs.nixlore.dev>
References: <137617@nixpkgs.nixlore.dev> <137617.patch.590c962ae1d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137617#discussion_r707588522
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/newer-setuptools_scm.patch b/pkgs/development/python-modules/black/newer-setuptools_scm.patch
> @@ -0,0 +1,12 @@
> +Upstream patch with whitespace change:
> +https://github.com/psf/black/commit/41e670064063e3e221b1c3c40db5aaae784b5231.patch
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -23,1 +23,1 @@ extend-exclude = '''
> +-requires = ["setuptools>=41.0", "setuptools_scm~=6.0.1", "wheel"]
> ++requires = ["setuptools>=45.0", "setuptools_scm[toml]>=6.3.1", "wheel"]

this should probably be
```suggestion
+requires = ["setuptools>=45.0", "setuptools_scm[toml]~=6.0", "wheel"]
```

assuming that setuptools_scm does do breaking changes between major versions

Also, I would prefer the usage of `substituteInPlace` as editing patches is more of a maintenance burden
