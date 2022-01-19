From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: init at 1.12.6
Date: Wed, 19 Jan 2022 13:26:46 +0000
Message-ID: <155390.rc787742179@nixpkgs.nixlore.dev>
In-Reply-To: <155390.r856789460@nixpkgs.nixlore.dev>
References: <155390@nixpkgs.nixlore.dev> <155390.r856789460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155390#discussion_r787742179
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8497,7 +8497,13 @@ in {
> [...]
>    resampy = callPackage ../development/python-modules/resampy { };
>  
> -  resolvelib = callPackage ../development/python-modules/resolvelib { };
> +  resolvelib = callPackage ../development/python-modules/resolvelib {
> +    # when upgrading ensure the new version is compatible with Ansible
> +    # https://github.com/NixOS/nixpkgs/pull/128636
> +    # https://github.com/ansible/ansible/blob/devel/requirements.txt
> +    version = "0.5.5";

please keep this in the expression
