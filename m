From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtdatavis3d: init module
Date: Fri, 05 May 2023 00:59:37 +0000
Message-ID: <224356.c1535570766@nixpkgs.nixlore.dev>
In-Reply-To: <224356@nixpkgs.nixlore.dev>
References: <224356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224356#issuecomment-1535570766
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I locally packaged (and plan to upstream) [nitrokey-app2](https://github.com/Nitrokey/nitrokey-app2/) (the new rewrite in python). For this, I had to package PyQt5-stubs which has a ton of dependencies, among which is python3Packages.pyqtdatavisualization, which needs qt5.qtdatavis3d.

Instead of creating a MR for qt5.qtdatavis3d, python3Packages.{pyqtchart, pyqt3d, pyqtdatavisualization}, fixes to pyqt5 (fix QtConnectivity, add QtSerialPort, add QtDesigner), PyQt5-stubs, nitrokey-app2, I chose to create separate PRs. My plan would be this PR (qt5.qtdatavis3d), then another one for all the pyqt changes, then nitrokey-app2.
