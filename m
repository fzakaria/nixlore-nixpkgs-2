From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.class-registry: Add typing as propagatedBuildInput when python2
Date: Mon, 23 Nov 2020 07:59:10 +0000
Message-ID: <104630.rc528519695@nixpkgs.nixlore.dev>
In-Reply-To: <104630.patch.d3ed9f7aa7fd@nixpkgs.nixlore.dev>
References: <104630@nixpkgs.nixlore.dev> <104630.patch.d3ed9f7aa7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104630#discussion_r528519695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/class-registry/default.nix b/pkgs/development/python-modules/class-registry/default.nix
> @@ -15,7 +17,7 @@ buildPythonPackage rec {
>      sha256 = "0zjf9nczl1ifzj07bgs6mwxsfd5xck9l0lchv2j0fv2n481xp2v7";
>    };
>  
> -  propagatedBuildInputs = [ six ];
> +  propagatedBuildInputs = [ six ] ++ lib.optional (!isPy3k) typing;

```suggestion
  propagatedBuildInputs = [ six ] ++ lib.optional (isPy27) typing;
```

Small nitpick: Also the arguments would need an update.
