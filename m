From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-esxi-hardware: refactor from python2 to python3
Date: Sun, 01 Nov 2020 09:44:32 +0000
Message-ID: <102282.rc515593917@nixpkgs.nixlore.dev>
In-Reply-To: <102282.rc515572551@nixpkgs.nixlore.dev>
References: <102282@nixpkgs.nixlore.dev> <102282.rc515572551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102282#discussion_r515593917
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/esxi.nix b/pkgs/servers/monitoring/plugins/esxi.nix
> @@ -27,7 +27,7 @@ in python2Packages.buildPythonApplication rec {
>      runHook postInstall
>    '';
>  
> -  propagatedBuildInputs = with python2Packages; [ pywbem ];
> +  propagatedBuildInputs = with python3Packages; [ pywbem requests ];

`setuptools` is a default build dependency, so this test will always succeed during a build, regardless of whether `setuptools` is available during runtime outside a build. Note this is also a bit of an issue with `pythonImportsCheck` and all tests.
