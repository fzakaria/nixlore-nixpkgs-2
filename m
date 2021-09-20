From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] py-slvs: Init at 1.0.1
Date: Mon, 20 Sep 2021 12:19:45 +0000
Message-ID: <138630.rc712113548@nixpkgs.nixlore.dev>
In-Reply-To: <138630.patch.cc108d5e37ae@nixpkgs.nixlore.dev>
References: <138630@nixpkgs.nixlore.dev> <138630.patch.cc108d5e37ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138630#discussion_r712113548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-slvs/default.nix b/pkgs/development/python-modules/py-slvs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +        sha256 = "c2ec1491825a8b005d8ec8d276b9069aa8a7d82f0ea41e819e15e49e44a8bf51";
> +      };
> +    };
> +  };
> +
> +key = with python.passthru; if isPy39 then
> +  "py39" else if isPy38 then "py38" else if isPy37 then "py37" else if isPy36 then "py36"
> +  else if isPy35 then "py35" else "py27";

Why not use python.version?
