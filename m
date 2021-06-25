From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: 1.8.1 -> unstable-2021-04-11
Date: Fri, 25 Jun 2021 18:21:01 +0000
Message-ID: <128070.c868750688@nixpkgs.nixlore.dev>
In-Reply-To: <128070@nixpkgs.nixlore.dev>
References: <128070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128070#issuecomment-868750688
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't get the gui working
```
{ lib, fetchFromGitHub, python3Packages, unstableGitUpdater, gnupg, wrapQtAppsHook, qtbase, qttools }:

python3Packages.buildPythonApplication rec {
  pname = "apt-offline";
  version = "unstable-2021-04-11";

  src = fetchFromGitHub {
    owner = "rickysarraf";
    repo = pname;
    rev = "4e4b3281d004d1ece4833b7680e2b5b091402a03";
    sha256 = "1lk4186h2wc8fphd592rhq7yj4kgc7jjawx4pjrs6pg4n0q32pl6";
  };

  nativeBuildInputs = [ wrapQtAppsHook ];

  postPatch = ''
    substituteInPlace org.debian.apt.aptoffline.policy \
      --replace /usr/bin/ "$out/bin"

    substituteInPlace apt-offline-gui-pkexec \
      --replace /usr/bin/ "$out/bin"

    substituteInPlace apt_offline_core/AptOfflineCoreLib.py \
      --replace /usr/bin/gpgv "${gnupg}/bin/gpgv"
  '';

  preBuild = ''
    pushd apt_offline_gui
    ./genui.sh
    popd
  '';

  buildInputs = [ qtbase qttools ];

  propagatedBuildInputs = with python3Packages; [
    pyqt5
  ];

  doCheck = false;

  pythonimportsCheck = [ "apt-offline" ];

  passthru.updateScript = unstableGitUpdater {
    url = "https://github.com/rickysarraf/apt-offline.git";
  };

  meta = with lib; {
    description = "Offline APT package manager";
    license = licenses.gpl3;
    maintainers = [ ];
    platforms = platforms.linux;
  };
}
```
```
./result/bin/apt-offline-gui
Traceback (most recent call last):
  File "/nix/store/mlvfh0hzsd3zn5l7yjyl63lxmfcrzzmi-apt-offline-unstable-2021-04-11/bin/.apt-offline-gui-wrapped", line 29, in <module>
    from apt_offline_gui.AptOfflineQtMain import AptOfflineQtMain
  File "/nix/store/mlvfh0hzsd3zn5l7yjyl63lxmfcrzzmi-apt-offline-unstable-2021-04-11/lib/python3.8/site-packages/apt_offline_gui/AptOfflineQtMain.py", line 4, in <module>
    from apt_offline_gui.Ui_AptOfflineQtMain import Ui_AptOfflineMain
ModuleNotFoundError: No module named 'apt_offline_gui.Ui_AptOfflineQtMain'
```
