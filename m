From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible-core: fix ansible-galaxy
Date: Tue, 29 Jun 2021 16:51:33 +0000
Message-ID: <128636.rc660797603@nixpkgs.nixlore.dev>
In-Reply-To: <128636.patch.df36c9e43630@nixpkgs.nixlore.dev>
References: <128636@nixpkgs.nixlore.dev> <128636.patch.df36c9e43630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128636#discussion_r660797603
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
> @@ -22,10 +23,24 @@
> [...]
>  let
> +
>    ansible-collections = callPackage ./collections.nix {
>      version = "4.1.0";
>      sha256 = "0rrivq1g0vizah8zmf012lzig2xxfk5x1371k16s3nn4zfkwqqgm";
>    };
> +
> +  # resolvelib 0.x minor versions are breaking.

Wow, that's disappointing. Thanks for reporting this.
