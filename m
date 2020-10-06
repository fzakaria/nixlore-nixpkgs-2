From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Tue, 06 Oct 2020 22:35:07 +0000
Message-ID: <99685.c704588880@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-704588880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3.8.2 gnuradio expects `gsettings` to be on the path to detect the dark theme, had to add nixpkgs.glib to my installed packages

Once again thanks for the tests. Your help is valuable. We could add glib to the `PATH` of the wrapper.

> I'm also missing all the icons, but I have that with other programs, too, I think thats a problem of my session configuration.

What Window manager are you using?

> With with qtgui enabled, I get the following stacktrace

Interesting stacktrace. It seems as if Gnuradio's qt-gui feature is not compatible with qt5.14, but expects 5.15. The build of this feature is used with `qt5` which points as of today to `qt515` according to this:

https://github.com/doronbehar/nixpkgs/blob/7678dd675453a19674d2f20f1c748acd7c035fdd/pkgs/top-level/all-packages.nix#L15003-L15004

But, the final derivation doesn't even retain references to qtbase for instance. Hence I conclude that it's an environment issue.

1. Could you tell how do you attempt at running that preconfigured sample please?
2. What's the output of `env | grep QT_PLUGIN_PATH` on your machine when you run the companion?

I've updated once more the wrapper to set `QT_PLUGIN_PATH` and `QML2_IMPORT_PATH` as well. Could you please recheck now @wirew0rm ?
