From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cpuinfo: add sysctl to runtime dependencies
Date: Sat, 06 Mar 2021 02:33:33 +0000
Message-ID: <115220.rc588818963@nixpkgs.nixlore.dev>
In-Reply-To: <115220.rc588818526@nixpkgs.nixlore.dev>
References: <115220@nixpkgs.nixlore.dev> <115220.rc588818526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115220#discussion_r588818963
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-cpuinfo/default.nix b/pkgs/development/python-modules/py-cpuinfo/default.nix
> @@ -15,6 +17,10 @@ buildPythonPackage rec {
>       sha256 = "10qfaibyb2syiwiyv74l7d97vnmlk079qirgnw3ncklqjs0s3gbi";
>    };
>  
> +  # On Darwin sysctl is used to read CPU information.
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [ sysctl ];

That is odd, since you already added it to propagatedBuildInputs, which are available during the checkPhase. I'm not sure if sysctl even needs to be propagated. It would probably even be sufficient as buildInputs.
