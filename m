From: "gonsoos" <gonsoos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: UI controls in the "preferences" pages are broken
Date: Mon, 11 Dec 2023 12:52:41 +0000
Message-ID: <248357.c1850020525@nixpkgs.nixlore.dev>
In-Reply-To: <248357@nixpkgs.nixlore.dev>
References: <248357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248357#issuecomment-1850020525
X-GitHub-Login: gonsoos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this issue when bumping the Anki ebuild for Gentoo. In my case, PyQt6 was lacking support for the SVG image format. Compiling PyQt6 with `--enable=QtSvg --enable=QtSvgWidgets` fixed the issue.

If you unzip the compiled `aqt*.wheel` you'll find several SVG checkbox icons under `_aqt/data/qt/icons/check*.svg`.

Maybe this is the case here, too? Unfortunately, I'm not familiar with Nix, so I can't debug this yet.
