From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 02 Feb 2021 15:15:39 +0000
Message-ID: <104003.rc568682855@nixpkgs.nixlore.dev>
In-Reply-To: <104003.rc559859864@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.rc559859864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r568682855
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

Well, `daphne` and any other ASGIs need access to the python files of `etebase-server`, which is why I need to have it as a library as well.
