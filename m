From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 26 Sep 2020 22:16:40 +0000
Message-ID: <98734.rc495500932@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495500932
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zerobin/default.nix b/pkgs/development/python-modules/zerobin/default.nix
> @@ -1,24 +1,28 @@
> [...]
> +    rev = "v1.0.5";
> +    sha256 = "sha256-JvgPWkycHJApHZJcvf3Oxm0fq625jr0FJ5/6IRAc3rU";
>    };
>  
> -  propagatedBuildInputs = [ cherrypy bottle lockfile clize ];
> +  propagatedBuildInputs = [ appdirs beaker bleach bottle cherrypy clize lockfile paste ];
>  
>    # zerobin doesn't have any tests, but includes a copy of cherrypy which

If we remove cherrypy, then this comment will no longer make much sense: I suggest removing the mention, or maybe removing `doCheck = false` entirely (not sure if it'll still build successfully)
