From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Sun, 18 Oct 2020 22:14:54 +0000
Message-ID: <101034.rc507223311@nixpkgs.nixlore.dev>
In-Reply-To: <101034.r511263032@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.r511263032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507223311
X-GitHub-Login: catern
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

It looks like hydrus doesn't have a setup.py, so the buildPythonPackage really doesn't do much...
