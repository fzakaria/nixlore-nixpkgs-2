From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: wrap binaries in all outputs
Date: Mon, 13 Jul 2020 15:26:01 +0000
Message-ID: <92710.c657626703@nixpkgs.nixlore.dev>
In-Reply-To: <92710@nixpkgs.nixlore.dev>
References: <92710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92710#issuecomment-657626703
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on #85306, because I wanted to use `qdbusviewer` from `qt5.qttools` ([qttools.nix](https://github.com/NixOS/nixpkgs/blob/704b49db972b7d862712575c2399e02d887ce39e/pkgs/development/libraries/qt-5/modules/qttools.nix)).

Adding `nativeBuildInputs = [ wrapQtAppsHook ]` didn't work, because:
1. The `bin` output is not the first output
2. The binaries are installed in multiple outputs

This took me a while to figure out and was a bit surprising.

Allowing `wrapQtAppsHook` to run once for each output seemed to help in both cases and should not impact any package.

If only running for the first output the expected behavior, it might be be worth a comment in `wrap-qt-apps-hook.sh` or the `nixpkgs` manual, instead of this PR.
