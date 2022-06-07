From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: add patch: use qt.conf from NIXOS_QT_CONF
Date: Tue, 07 Jun 2022 17:34:02 +0000
Message-ID: <174306.c1148971242@nixpkgs.nixlore.dev>
In-Reply-To: <174306@nixpkgs.nixlore.dev>
References: <174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174306#issuecomment-1148971242
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyqt6 -> buildPythonPackage -> buildPhase -> `python -m pip wheel`
-> pyqt-builder builder.py -> sip builder.py -> `os.environ["NIXOS_QT_CONF"]` is empty

here its no problem as the value is constant, so no need to export
