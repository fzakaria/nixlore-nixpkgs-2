From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: 0.41 -> 0.42
Date: Fri, 15 Jul 2022 09:30:08 +0000
Message-ID: <181255.rc921989857@nixpkgs.nixlore.dev>
In-Reply-To: <181255.rc919867540@nixpkgs.nixlore.dev>
References: <181255@nixpkgs.nixlore.dev> <181255.rc919867540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181255#discussion_r921989857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wakeonlan/default.nix b/pkgs/tools/networking/wakeonlan/default.nix
> @@ -2,18 +2,20 @@
> [...]
> +    sha256 = "sha256-zCOpp5iNrWwh2knBGWhiEyG9IPAnFRwH5jJLEVLBISM=";
>    };
>  
>    outputs = [ "out" ];
>  
>    nativeBuildInputs = [ installShellFiles ];
> +  # checkInputs = [ perl534Packages.TestPerlCritic perl534Packages.TestPod perl534Packages.TestPodCoverage ];
> +  doCheck = false;  # Missing package for https://github.com/genio/test-spelling to run tests

Then the makefile should be patched or we only run the command to run the tests. Linting and formatting checks are of no interest for us.
