From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: need ping from inetutils on darwin
Date: Mon, 28 Nov 2022 06:19:38 +0000
Message-ID: <202277.c1328599510@nixpkgs.nixlore.dev>
In-Reply-To: <202277@nixpkgs.nixlore.dev>
References: <202277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202277#issuecomment-1328599510
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out resholve is not capable of handling ping (see https://github.com/abathur/resholve/issues/29).

The issue here both isn't strictly that resholve can't handle ping. It's that some executables need setuid security wrappers which are handled outside of the normal function of basic Nix. Nix will give resholve an apparently-fine path to the executable, but it won't actually be runnable because it isn't wrapped. It's a trap no matter how we slice it.

I'll be overjoyed to throw this Nix-specific stumbling block out of resholve once there's a solution on the Nix/nixpkgs side. For now, it's there to keep people from making broken packages, raise awareness about the problem, help me gather information about where it crops up, and hopefully shake a creative solution loose.
