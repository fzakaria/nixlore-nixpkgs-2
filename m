From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sat, 03 Dec 2022 01:26:53 +0000
Message-ID: <187032.rc1038658550@nixpkgs.nixlore.dev>
In-Reply-To: <187032.rc1036233630@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev> <187032.rc1036233630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r1038658550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-requirements-txt/default.nix b/pkgs/development/python-modules/hatch-requirements-txt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    hatchling
> +  ];
> +
> +  pythonImportsCheck = [
> +    (builtins.replaceStrings ["-"] ["_"] pname)

Which suggested fixes you mean?

We never substitute pythonImportsCheck because it is pure coincidence that it matches pname at all and things likely break when normalizing pname.
