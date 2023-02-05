From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Sun, 05 Feb 2023 12:01:21 +0000
Message-ID: <213832.rc1096672778@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.14f7b52785a1@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.14f7b52785a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1096672778
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytablewriter/default.nix b/pkgs/development/python-modules/pytablewriter/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    hash = "sha256-+IOHnmdd9g3SoHyITJJtbJ0/SAAmwWmwX5XeqsO34EM=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    dataproperty
> +    mbstrdecoder
> +    pathvalidate
> +    setuptools

setuptools shall not be propagated in most cases as it is a build-time only dependency. And it might not be required in the first place, as the default for `buildPythonPackage` is to treat the package as setuptools based, adding necessary dependencies.
