From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 22:11:23 +0000
Message-ID: <253218.c1705732426@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1705732426
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea why `postBuild` doesn't include `waylandPreExec` unless it is used in the string? I tried using `qrWrapperArgs = ... ++ lib.optional waylandSupport [ "--run \"$waylandPreExec\"" ]` but it didn't show up in the wrapper.

**Edit:** Because the shell variable is expanded and included at build time. Duh.

I cherry-picked your commit @getchoo and agree this is better. Still think `wrapQtAppsHook` ought to only be used for Qt-related things, such as dependencies and flags, not necessarily runtime dependencies related to application functionality. But I reverted that change.

Replaced your `stdenv.isLinux || !waylandSupport` with logical implication (`->`) because that's what it's for. Also added another optional argument, `shellWrapper`, that can be used independently, along with an assert (with the intent of adding more should the need arise) that `waylandSupport` requires `shellWrapper`.

Ready for review.
