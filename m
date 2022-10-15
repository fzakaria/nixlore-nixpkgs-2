From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix epub-viewer
Date: Sat, 15 Oct 2022 13:48:46 +0000
Message-ID: <195460.c1279749720@nixpkgs.nixlore.dev>
In-Reply-To: <195460@nixpkgs.nixlore.dev>
References: <195460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195460#issuecomment-1279749720
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, this is causing calibre (specifically `qtwebengine-6.4.0`) to be built from source, but I'm not sure why. This takes more than a few hours and results in OOM errors on a 16gb machine. I'm not sure why hydra didn't build qtwebengine-6.4.0 and I don't know how to check

It causes qtwebengine-6 to be built because it is a dependency of calibre-6, specifically epub-viewer and other binaries.

If you don't need epub-viewer or other binaries that depend on qtwebengine-6 you could remove that dependency on a nixpkgs fork or override.
