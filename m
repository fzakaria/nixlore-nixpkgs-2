From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 19 Jan 2021 16:30:36 +0000
Message-ID: <104003.rc560311755@nixpkgs.nixlore.dev>
In-Reply-To: <104003.rc559859864@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.rc559859864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r560311755
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    packageOverrides = self: super: {
> +      django = super.django_3;
> +    };
> +  };
> +in
> +  with py.pkgs;
> +
> +buildPythonPackage  rec {

I'm pretty sure I need a python package not app for the python env setup to work anyway:
```
  pythonEnv = pkgs.python3.withPackages (ps: with ps;
    [ etebase-server daphne ]);
```
So, this is probably the best solution.
