From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qgis fails to build with "error: 'QVariant sipQgsSettingsEntryColor::convertToVariant(const QVariant&) const' marked 'override', but does not override" and other errors
Date: Sun, 13 Nov 2022 11:10:47 +0000
Message-ID: <196432.c1312704418@nixpkgs.nixlore.dev>
In-Reply-To: <196432@nixpkgs.nixlore.dev>
References: <196432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196432#issuecomment-1312704418
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting 9ab916905a5cd0bb4f47ada93f81b587d1fc8565 (python-modules/sip: 6.6.2 -> 6.7.1) and 8b091f7c247a5057d3f31aaf07759021d1782a16 (python-modules/pyqt-builder: 1.13.0 -> 1.14.0) (both parts of PR #194833) would fix this, but would probably break other stuff, wouldn't it? @hqurve in https://github.com/NixOS/nixpkgs/pull/199535#issuecomment-1312455943 suggests to rather bump python-modules/sip further to 6.9.4.

Either would cause 261 rebuilds.

@nrdxp, what do you (as new maintainer of python-modules/sip, author of PR #194833 and as one of the NixOS release-engineers) advise? It'd be really nice to have working QGIS versions in the NixOS 22.11 release.
