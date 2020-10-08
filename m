From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 12:42:21 +0000
Message-ID: <99956.c705541653@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705541653
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we'll put a pyqt5-py3 attribute in every libsForQt5 attrset? This way, in all-packages.nix you could simply libsForQt514.callPackage and then in the expression import pyqt5-py3 directly.

No, definitely not that. That's regressing to the situation we had years ago, when we had Python libraries of different versions in the top-level. In that case I would be more in favor of having `python3` in `libsForQt5` with that version of Qt, but that's also not really a solution, because it would mean the entire dependency tree would use that `python` with Qt.

Overriding, while a feature, is an ugly system. Often it seems fine, but here we see the limitation of the current implementation.

But, so far, it does not seem like there are many packages that need the override, right?
