From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ruffus: 2.8.1 -> 2.8.4, fix build
Date: Sun, 27 Sep 2020 18:50:59 +0000
Message-ID: <98814.rc495602968@nixpkgs.nixlore.dev>
In-Reply-To: <98814.rc495515647@nixpkgs.nixlore.dev>
References: <98814@nixpkgs.nixlore.dev> <98814.rc495515647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98814#discussion_r495602968
X-GitHub-Login: jonringer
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

I would say enable it, and just disable tests on darwin. If a darwin user does have an issue, hopefully they will create an issue with steps to reproduce error.
