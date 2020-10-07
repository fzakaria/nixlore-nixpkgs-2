From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade python sip
Date: Wed, 07 Oct 2020 09:45:46 +0000
Message-ID: <99936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99936
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SIP python module ([homepage](https://www.riverbankcomputing.com/software/sip/download)) says sip v4 is no longer supported, and it's the only version we ship. See also [`8e41a44` (#99933)](https://github.com/NixOS/nixpkgs/pull/99933/commits/8e41a44dc9b1bc91f0d1129255e9d48b4e25f19c).

It seems there have been breaking changes in v5. They also ship it in pypi. I haven't done the update to sip myself because the `sip-module` override mechanism and the `configurePhase` are not compatible with v5, and they are used by pyqt5 for example. There are many uncommentted sip related workarounds in pyqt5's expression. For instance:

https://github.com/NixOS/nixpkgs/blob/433db454f3f6925addb1d7e26f134ef67567ac02/pkgs/development/python-modules/pyqt/5.x.nix#L18-L29

And:

https://github.com/NixOS/nixpkgs/blob/433db454f3f6925addb1d7e26f134ef67567ac02/pkgs/development/python-modules/pyqt/5.x.nix#L106-L117

cc @sander

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99936
