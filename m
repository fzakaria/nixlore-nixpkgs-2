From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mopidy-youtube: 3.4 -> 3.5
Date: Fri, 25 Feb 2022 10:51:31 +0000
Message-ID: <159320.rc814669860@nixpkgs.nixlore.dev>
In-Reply-To: <159320.patch.9f84ed0b43d2@nixpkgs.nixlore.dev>
References: <159320@nixpkgs.nixlore.dev> <159320.patch.9f84ed0b43d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159320#discussion_r814669860
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -28,20 +28,7 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    "test_get_default_config"
> -  ];
> -
> -  disabledTestPaths = [
> -    # Fails with an import error
> -    "tests/test_backend.py"
> -  ];
> +  doCheck = false;

I doubt that the complete test suite fails. Failing tests should be added to `disabledTests` or `disabledTestPaths`.

Can you post the `pytestCheckPhase` output please?
