From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ruffus: 2.8.1 -> 2.8.4, fix build
Date: Sun, 27 Sep 2020 11:26:38 +0000
Message-ID: <98814.rc495562827@nixpkgs.nixlore.dev>
In-Reply-To: <98814.rc495515647@nixpkgs.nixlore.dev>
References: <98814@nixpkgs.nixlore.dev> <98814.rc495515647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98814#discussion_r495562827
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruffus/default.nix b/pkgs/development/python-modules/ruffus/default.nix
> @@ -9,45 +9,39 @@
> [...]
>  
>    meta = with stdenv.lib; {
>      description = "Light-weight Python Computational Pipeline Management";
>      homepage = "http://www.ruffus.org.uk";
>      license = licenses.mit;
>      maintainers = [ maintainers.kiwi ];
> +    # tests very flaky & hang often
> +    broken = stdenv.isDarwin;

Just the test suite, but I don't have a realistic example to exercise this package properly.
