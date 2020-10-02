From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Fri, 02 Oct 2020 21:33:06 +0000
Message-ID: <96624.rc499059703@nixpkgs.nixlore.dev>
In-Reply-To: <96624.rc479690137@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.rc479690137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r499059703
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "0ab8ic9bk644i8134z044kpcf6pvawqf4rq4xgv1p11msbs82ybq";
> +  };
> +  
> +  buildInputs = pyModuleDeps;
> +  propagatedBuildInputs = pyModuleDeps;
> +  
> +  # Needs internet connection
> +  doCheck = false;

That usually means we can test one or the other, but not both. Also if there are circular dependencies add a comment to explain that.
