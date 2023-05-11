From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix/update python3Packages.skyfield/assay
Date: Thu, 11 May 2023 11:17:28 +0000
Message-ID: <231267.rc1191014832@nixpkgs.nixlore.dev>
In-Reply-To: <231267.patch.75acbc190e87@nixpkgs.nixlore.dev>
References: <231267@nixpkgs.nixlore.dev> <231267.patch.75acbc190e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231267#discussion_r1191014832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skyfield/default.nix b/pkgs/development/python-modules/skyfield/default.nix
> @@ -1,22 +1,34 @@
> [...]
> +    runHook postPatch
> +  '';
> +
>    propagatedBuildInputs = [ certifi numpy sgp4 jplephem ];
>  
>    nativeCheckInputs = [ pandas ipython matplotlib assay ];
>  
> +  doCheck = lib.versionOlder python.version "3.11";

Missing comment
