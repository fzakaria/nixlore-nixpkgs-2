From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cpuinfo: add sysctl to runtime dependencies
Date: Sat, 06 Mar 2021 04:42:04 +0000
Message-ID: <115220.rc588831788@nixpkgs.nixlore.dev>
In-Reply-To: <115220.patch.d4b7278fbdf6@nixpkgs.nixlore.dev>
References: <115220@nixpkgs.nixlore.dev> <115220.patch.d4b7278fbdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115220#discussion_r588831788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-cpuinfo/default.nix b/pkgs/development/python-modules/py-cpuinfo/default.nix
> @@ -15,9 +17,12 @@ buildPythonPackage rec {
>       sha256 = "10qfaibyb2syiwiyv74l7d97vnmlk079qirgnw3ncklqjs0s3gbi";
>    };
>  
> +  # On Darwin sysctl is used to read CPU information.
> +  propagatedBuildInputs = lib.optionals stdenv.isDarwin [ sysctl ];

When propagating checkInputs shouldn't require sysctl but I tested it and the test fails. Maybe we need to hardcode the path or wrap python to set the path right?
