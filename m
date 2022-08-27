From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Sat, 27 Aug 2022 11:34:50 +0000
Message-ID: <188306.rc956572394@nixpkgs.nixlore.dev>
In-Reply-To: <188306.patch.2fcdcc75bf22@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.patch.2fcdcc75bf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r956572394
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -58,24 +65,32 @@
> [...]
> +  version = "2.3.4";
>  
>    airflow-src = fetchFromGitHub rec {
>      owner = "apache";
>      repo = "airflow";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-N+6ljfSo6+UvSAnvDav6G0S49JZ1VJwxmaiKPV3/DjA=";
> +    # Required because the GitHub archive tarballs don't appear to include tests

?!

Can confirm this, and am kinda shocked. It looks like it's possible to "overwrite" the zip file that will be served for a particular tag by having a release asset named similarly.
