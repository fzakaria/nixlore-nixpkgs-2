From: "stevalkr" <stevalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: evo
Date: Thu, 28 Sep 2023 07:25:30 +0000
Message-ID: <257788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257788
X-GitHub-Login: stevalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python package for the evaluation of odometry and SLAM.

It is a wide-used benchmark tool for SLAM and odometry, so I wish we could have it in the repo. It has a dependency not in the repo too, I've made both of them work in my project but untested on other platforms.

**Metadata**

* homepage URL: https://github.com/MichaelGrupp/evo
* source URL: https://github.com/MichaelGrupp/evo
* license: gpl3
* platforms: unix, linux, darwin, ...
```nix
        rosbags =
          let
            lib = pkgs.lib;
            fetchFromGitLab = pkgs.fetchFromGitLab;

            rosbags =
              rec {
                pname = "rosbags";
                version = "v0.9.16";

                src = fetchFromGitLab {
                  owner = "ternaris";
                  repo = "rosbags";
                  rev = "refs/tags/${version}";
                  sha256 = "sha256-gj9SLSd4cBO4/+oKM7BsHUmLJlXUQ2h6ntgaCGNg4Ds=";
                };

                doCheck = false;

                propagatedBuildInputs = with pkgs.python311Packages; [
                  lz4
                  numpy
                  zstandard
                  ruamel-yaml
                  ];

                meta = with lib; {
                  homepage = "https://gitlab.com/ternaris/rosbags";
                  description = "Rosbags is the pure python library for everything rosbag";
                  license = licenses.asl20;
                  maintainers = with maintainers; [ etherswangel ];
                };
              };
          in
          pkgs.python311Packages.buildPythonPackage rosbags;

        evo =
          let
            lib = pkgs.lib;
            fetchFromGitHub = pkgs.fetchFromGitHub;

            evo =
              rec {
                pname = "evo";
                version = "v1.25.1";

                src = fetchFromGitHub {
                  owner = "MichaelGrupp";
                  repo = "evo";
                  rev = "refs/tags/${version}";
                  sha256 = "sha256-gj9SLSd4cBO4/+oKM7BsHUmLJlXUQ2h6ntgaCGNg4Ds=";
                };

                doCheck = false;

                propagatedBuildInputs = with pkgs.python311Packages; [
                  numpy
                  scipy
                  pandas
                  pyyaml
                  pillow
                  numexpr
                  seaborn
                  natsort
                  colorama
                  pygments
                  matplotlib
                  argcomplete
                  ] ++ [
                  rosbags
                  ];

                meta = with lib; {
                  homepage = "https://github.com/MichaelGrupp/evo";
                  description = "Python package for the evaluation of odometry and SLAM";
                  license = licenses.gpl3;
                  maintainers = with maintainers; [ etherswangel ];
                };
              };
          in
          pkgs.python311Packages.buildPythonApplication evo;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257788
