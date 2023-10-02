From: "stevalkr" <stevalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: evo
Date: Mon, 02 Oct 2023 11:38:25 +0000
Message-ID: <257788.c1742858011@nixpkgs.nixlore.dev>
In-Reply-To: <257788@nixpkgs.nixlore.dev>
References: <257788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257788#issuecomment-1742858011
X-GitHub-Login: stevalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code above doesn't really compile, there might be some bugs that nix ignored `rosbags` dependency... 

Here's the new version, I'm not familiar with nix yet so I need someone to test and build it into a derivation before creating a pull request.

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
                  sha256 = "sha256-Nn0jXveCyH+dJpI53CkPdUI8jzuaEGmVOR+KGdYUC68=";
                };

                doCheck = false;

                propagatedBuildInputs = with pkgs.python311Packages; [
                  lz4
                  numpy
                  zstandard
                  ruamel-yaml
                  setuptools
                  ];

                prePatch = ''
                  echo -e "from setuptools import setup" >> setup.py
                  echo -e "if __name__ == '__main__':" >> setup.py
                  echo -e "    setup()" >> setup.py
                '';

                meta = with lib; {
                  homepage = "https://gitlab.com/ternaris/rosbags";
                  description = "Rosbags is the pure python library for everything rosbag";
                  license = licenses.asl20;
                  maintainers = with maintainers; [ walker ];
                };
              };
          in
          pkgs.python311Packages.buildPythonApplication rosbags;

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
                  maintainers = with maintainers; [ walker ];
                };
              };
          in
          pkgs.python311Packages.buildPythonApplication evo;
```
