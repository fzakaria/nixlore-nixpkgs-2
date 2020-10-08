From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 15:51:09 +0000
Message-ID: <99956.c705661044@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705661044
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically we don't have to build them all. Somehow jack packages got changed outputs and that triggerred many rebuilds I can't explain.

I'm dictating now the policy where only if I change `libsForQt{514 -> 5}` I test the rebuild, and if it's only pyqt5 that has changed (because now it builds with qt5.15 of course), I don't test it. Some packages get bonus fixes such as double wrapping prevented.

As for that report: 

- Many gnuradio related should not worry as, for we have https://github.com/NixOS/nixpkgs/pull/99685, as explained in the big list at the top.
- webbrowser builds on hydra, so I'm surprised it failed, testing now.
- Some packages won't even evaluate so it shouldn't block the PR.
- Some packages fail to build on hydra as well, with unrelated errors - not blocking as well.
