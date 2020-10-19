From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Mon, 19 Oct 2020 01:42:12 +0000
Message-ID: <101034.rc507331988@nixpkgs.nixlore.dev>
In-Reply-To: <101034.rc507223311@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.rc507223311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507331988
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrus/default.nix b/pkgs/development/python-modules/hydrus/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      -i ./hydrus/core/HydrusFlashHandling.py
> +
> +  '';
> +
> +  installPhase = ''
> +    # Move the hydrus module and related directories
> +    mkdir -p $out/${python.sitePackages}
> +    mv {hydrus,static} $out/${python.sitePackages}

I tried using the normal `mkDerivation`, but `buildPythonPackage` still does a few things that are required that I can't figure out how to cleanly replicate, such as `wrapPythonPrograms <https://nixos.org/manual/nixpkgs/stable/index.html#buildpythonpackage-function>`.

Note that I do use `format = "other";`, hopefully this is a case where that does actually make sense.

[Reference](https://nixos.org/manual/nixpkgs/stable/index.html#buildpythonpackage-parameters)
