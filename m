From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Fri, 01 Sep 2023 08:29:01 +0000
Message-ID: <203093.rc1312733051@nixpkgs.nixlore.dev>
In-Reply-To: <203093.rc1290910700@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.rc1290910700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1312733051
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  passthru.optional-dependencies = {
> +    matplotlib = [ matplotlib ];
> +    matrices = [ numpy ];
> +    quantities = [ numpy quantities ];
> +  };
> +
> +  propagatedBuildInputs = [ ordered-set ] ++

Great point!
I'm removing those dependencies so people using the library can just add what they need.
