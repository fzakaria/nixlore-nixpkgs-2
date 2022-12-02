From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsNativeComp: nearly half native-compiled eln files for builtin libs are missing
Date: Fri, 02 Dec 2022 03:49:34 +0000
Message-ID: <170426.c1334727163@nixpkgs.nixlore.dev>
In-Reply-To: <170426@nixpkgs.nixlore.dev>
References: <170426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170426#issuecomment-1334727163
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are other side-effects caused by skipping the tarball. This [comment by an emacs maintainer](https://old.reddit.com/r/emacs/comments/b2vv47/running_emacs_without_the_fat/ej3rpsf/?context=1) claims, for example, that bootstrapping is only expected to happen to emacs developers. Part of bootstrapping is converting the Japanese input method dictionaries, and this takes some amount of time. They're in the tarball at `lisp/leim/ja-dic/ja-dic.el`, but are absent in the git checkout.

That's a good point, I would still rather inflate build times a bit and exercise bootstrapping as a part of our regular build though to completely avoid these types of issues.
