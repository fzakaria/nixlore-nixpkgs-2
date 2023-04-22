From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayimg: fix cross
Date: Sat, 22 Apr 2023 18:44:27 +0000
Message-ID: <227654.c1518725592@nixpkgs.nixlore.dev>
In-Reply-To: <227654@nixpkgs.nixlore.dev>
References: <227654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227654#issuecomment-1518725592
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, but can you explain why this actually fixes cross-compilation, is the reason documented anywhere like it is for pkg-config?

wayland-scanner is executed during build build

https://github.com/artemsen/swayimg/blob/941d2fbe3c62f20de799fd89c873b94677118370/meson.build#L82-L87
on native we reach the first dep and then the first conditional
on cross we reach the else

usually there's no if else so the issue shows up on native with strictDeps
