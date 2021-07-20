From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Tue, 20 Jul 2021 19:47:55 +0000
Message-ID: <126285.c883649960@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-883649960
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libtgvoip was never required, I packaged it for kotatogram at the time when there were no tg_owt and there were no problems with packaged libtgvoip. However, the only working way is using bundled libtgvoip now (or to patch libtgvoip's build scripts).

Packaged libtgvoip could still be used for e.g. packaging telega.el (if they still using it) with calls support. But the package is here for quite long time and no of other packages started to use it, so maybe it's a good idea to drop it...
