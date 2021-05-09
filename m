From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-appbuilder: unbreak
Date: Sun, 09 May 2021 18:07:27 +0000
Message-ID: <122330.rc628923807@nixpkgs.nixlore.dev>
In-Reply-To: <122330.patch.e7115b7da455@nixpkgs.nixlore.dev>
References: <122330@nixpkgs.nixlore.dev> <122330.patch.e7115b7da455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122330#discussion_r628923807
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
> @@ -20,22 +20,21 @@
> [...]
> -    sha256 = "076b020b0ba125339a2e710e74eab52648cde2b18599f7cb0fa1eada9bbb648c";
> +    sha256 = "sha256-+ZYrn2LnVORyYsnZtsH3JX+4XbGgAZZ/Eh6O5gUP+y4=";
>    };
>  
> -  checkInputs = [
> -    nose
> -  ];
> +  patches = [ ./flask-jwt-extended-4.1-compat.patch ];

With something like the example below we don't need to add the patch to our repo.

```suggestion
  patches = [
    # Upgrade flask_jwt_extended and PyJWT to the latest versions, https://github.com/dpgaspar/Flask-AppBuilder/pull/1610
    (fetchpatch {
      name = " flask_jwt_extended-and-pyjwt.patch";
      url = "https://github.com/dpgaspar/Flask-AppBuilder/commit/7097a7b133f27c78d2b54d2a46e4a4c24478a066.patch";
      sha256 = "000000000000000000000000000000000000000000000000000";
    })
  ];
```
