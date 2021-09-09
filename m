From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Thu, 09 Sep 2021 10:36:31 +0000
Message-ID: <137038.rc705204964@nixpkgs.nixlore.dev>
In-Reply-To: <137038.rc705070656@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.rc705070656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r705204964
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -11,20 +12,28 @@
> [...]
> +    rev = "v0.18.3";
> +    sha256 = "0a2h3bw5rkk23k4r04qc9maccg00nddssd7lfsps8nhp5agk1vyh";
>    };
>  
> +  # (1) The package has cythonized modules, whose .so libs will appear only in the wheel, i.e. in nix store;
> +  # (2) To stop Python from importing the wrong directory, i.e. the one in the build dir, not the one in nix store, `skimage` dir should be (re)moved;
> +  # (3) Therefore, tests should be run on the nix-store version.
> +  # Because of that, a custom checkPhase is needed along with the patch to add all the data/image files for testing, not only the "legacy" set.

Please see https://discourse.nixos.org/t/cant-import-cythonized-modules-at-checkphase/14207 about the problem with cythonized modules and checks.
