From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Wed, 02 Jun 2021 00:10:35 +0000
Message-ID: <121606.rc643564337@nixpkgs.nixlore.dev>
In-Reply-To: <121606.rc642371907@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.rc642371907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r643564337
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
> @@ -97,7 +97,10 @@ buildPythonPackage rec {
>        >> qiskit/optimization/__init__.py
>    '';
>  
> -  postInstall = "rm -rf $out/${python.sitePackages}/docs";  # Remove docs dir b/c it can cause conflicts.
> +  # This directory can cause conflicts w/ other packages
> +  postInstall = ''
> +    rm -rf $out/${python.sitePackages}/docs

Addressed in latest force-push. Removed all instances of ``rm -rf`` in all addressed packages.
