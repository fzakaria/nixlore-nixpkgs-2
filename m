From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Wed, 16 Nov 2022 19:33:34 +0000
Message-ID: <201359.c1317565104@nixpkgs.nixlore.dev>
In-Reply-To: <201359@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#issuecomment-1317565104
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was baffled to find out that I'd been using Firefox with XWayland all the time. As of 2022, I'd expect applications to use Wayland by default if they support it. Since this is just an environment variable and not a compile flag, and that setting it does not affect X11 support, I am not concerned about licensing stuff.

However, I think we should still provide a way to opt-out of Wayland, i.e. to force the usage of XWayland if desired. Since we are setting the environment variable in the wrapper, setting `MOZ_ENABLE_WAYLAND=0` won't work. Having a `firefox-x11` package as discussed above is a viable option.

An alternative would be to set this environment variable globally, for example as part of a `programs.firefox.wayland` option that defaults to true. The obvious disadvantage is that this would then only apply to NixOS systems.
