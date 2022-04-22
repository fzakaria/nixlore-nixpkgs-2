From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Fri, 22 Apr 2022 07:01:38 +0000
Message-ID: <165226.rc855824789@nixpkgs.nixlore.dev>
In-Reply-To: <165226.rc855149116@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.rc855149116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r855824789
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -2,39 +2,60 @@
> [...]
>      description = "A tool and library for easily deploying applications on Apache YARN";
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ alexbiehl ];
> -    broken = true; # maven repo src isn't stable
> +    maintainers = with maintainers; [ alexbiehl illustris ];
> +    # https://github.com/NixOS/nixpkgs/issues/48663#issuecomment-1083031627
> +    # replace with https://github.com/NixOS/nixpkgs/pull/140325 once it is merged
> +    broken = lib.traceIf isPy27 "${pname} not supported on ${python.executable}" isPy27;

As mentioned in the issue linked there, disabled can't be overridden. This is a treewide issue that affect multiple python packages (my last run-in with this was ipython). Until https://github.com/NixOS/nixpkgs/pull/140325 gets merged, this is the best way to mark a package as unsupported on a python version without completely blocking someone from overriding/patching it to work in their own derivation.
