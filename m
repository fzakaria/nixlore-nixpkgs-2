From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Tue, 05 Sep 2023 06:36:58 +0000
Message-ID: <253218.c1706026713@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1706026713
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still think `wrapQtAppsHook` ought to only be used for Qt-related things, such as dependencies and flags, not necessarily runtime dependencies related to application functionality. But I reverted that change.

I hope you are aware that `wrapQtAppsHook` is strictly needed here as we are packaging a Qt application. Double wrapping is bad practice, so the best way to go here is using `qtWrapperArgs`

Just go and take a look at other Qt packages. They all just use `qtWrapperArgs` to add more stuff
