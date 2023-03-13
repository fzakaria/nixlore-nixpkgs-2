From: "louisblin" <louisblin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.krb5: init at 0.4.1, python310Packages.k5test: 0.10.1 -> 0.10.3
Date: Mon, 13 Mar 2023 19:39:55 +0000
Message-ID: <202430.rc1134537659@nixpkgs.nixlore.dev>
In-Reply-To: <202430.patch.53cd415b1f79@nixpkgs.nixlore.dev>
References: <202430@nixpkgs.nixlore.dev> <202430.patch.53cd415b1f79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202430#discussion_r1134537659
X-GitHub-Login: louisblin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5043,6 +5043,8 @@ self: super: with self; {
>  
>    korean-lunar-calendar = callPackage ../development/python-modules/korean-lunar-calendar { };
>  
> +  krb5 = callPackage ../development/python-modules/krb5 { };

Any chance we could call this `pykrb5` to align with the repo name and avoid clashes with `pkgs.krb5`?

EDIT: actually, `pyspnego` still picks up the `krb5` from `pkgs` instead of `pkgs.pythonPackages` without doing that.
