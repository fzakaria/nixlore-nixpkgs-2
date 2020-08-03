From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Mon, 03 Aug 2020 04:21:10 +0000
Message-ID: <94108.c667794537@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-667794537
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the [demo application](https://github.com/wxWidgets/Phoenix/tree/master/demo) included in the source and everything seemed to work.

I did notice that some more dependencies were listed in the [`requirements.txt`](https://github.com/wxWidgets/Phoenix/blob/master/requirements/install.txt) file, so I added them to `propagatedBuildInputs`. They are only needed for certain modules, so maybe it makes more sense for downstream packages to pull in those dependencies if needed (which is probably what was done previously). For example, the demo application uses a module that needs `six`, but not ones that need `numpy` or `pillow`, so those dependencies would needlessly become part of the closure.
