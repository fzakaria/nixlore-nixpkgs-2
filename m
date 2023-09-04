From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 22:24:41 +0000
Message-ID: <253218.c1705738356@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1705738356
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still think wrapQtAppsHook ought to only be used for Qt-related things, such as dependencies and flags, not necessarily runtime dependencies related to application functionality. But I reverted that change.

i'm not really sure why? `wrapQtAppsHook` is only `wrapProgram` with some default arguments. the entire point of that function is to do exactly this - it's even the same one most apps implementing `NIXOS_OZONE_WL` use

> Also added another optional argument, shellWrapper

this option is a little odd to me. by itself it serves no real purpose besides slowing down prism's start up, and for anyone overriding the package or building it off of it, i think adding `makeWrapper` to `nativeBuildInputs` would be ok
