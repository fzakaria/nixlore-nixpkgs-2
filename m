From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib and alsa-plugins: impurities by default
Date: Tue, 30 Jan 2024 16:08:53 +0000
Message-ID: <187308.c1917380454@nixpkgs.nixlore.dev>
In-Reply-To: <187308@nixpkgs.nixlore.dev>
References: <187308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187308#issuecomment-1917380454
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @L-as it's an impurity that can be removed, and it's an interesting one that if not addressed, just leads to people doing fixes like setting `ALSA_PLUGIN_DIR` for every package that they discover this in. Such as #186692 or #168004. It may be fine to continue with this pattern of setting `ALSA_PLUGIN_DIR` whenever this is re-discovered in a particular package. I'm just not sure about it. It seemed worth bringing up to get some opinions.

Initially, I also found this pattern attractive, but it becomes more messy when it's a shared object instead of an executable that must be fixed. This involves either propagating the wrapper up to the executable that uses the shared object (example: https://github.com/NixOS/nixpkgs/pull/273757), or modifying the environment before `alsa-lib` gets called (example: https://github.com/NixOS/nixpkgs/pull/273955).

I think an aggregate package that handles the plugin loading (implemented in https://github.com/NixOS/nixpkgs/pull/277180) is much more clean and maintainable because it can work as a drop-in replacement for vanilla `alsa-lib`.
