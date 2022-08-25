From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Thu, 25 Aug 2022 17:28:54 +0000
Message-ID: <188306.rc955242666@nixpkgs.nixlore.dev>
In-Reply-To: <188306.patch.2fcdcc75bf22@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.patch.2fcdcc75bf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r955242666
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -65,17 +71,24 @@
> [...]
>  
>    airflow-src = fetchFromGitHub rec {
>      owner = "apache";
>      repo = "airflow";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-N+6ljfSo6+UvSAnvDav6G0S49JZ1VJwxmaiKPV3/DjA=";
> +    # Required because the GitHub archive tarballs don't appear to include tests
> +    leaveDotGit = true;

There might be a better way to do this, it's confusing to me why the release tarballs don't include tests even on GitHub (I'm familiar with people doing that for PyPI).
