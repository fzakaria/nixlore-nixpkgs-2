From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: 0.41 -> 0.42
Date: Wed, 13 Jul 2022 18:01:12 +0000
Message-ID: <181255.rc920362232@nixpkgs.nixlore.dev>
In-Reply-To: <181255.rc919867540@nixpkgs.nixlore.dev>
References: <181255@nixpkgs.nixlore.dev> <181255.rc919867540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181255#discussion_r920362232
X-GitHub-Login: melvyn2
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

I'm not too familiar with the project's architecture but it runs all of these tests when `make test` is ran, which is what the builder does during the check phase. I don't think there's a way to disable the spell tests specifically without patching the makefile.
