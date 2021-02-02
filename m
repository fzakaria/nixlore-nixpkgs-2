From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 02 Feb 2021 15:06:10 +0000
Message-ID: <104003.rc568675184@nixpkgs.nixlore.dev>
In-Reply-To: <104003.rc559859864@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.rc559859864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r568675184
X-GitHub-Login: mweinelt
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

We only use `buildPythonPackage` if the package has a library portion. If it has both we use `toPythonApplication`. And if it is only an application we use `buildPythonApplication`.
