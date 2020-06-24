From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: fix backward multiple outputs conditional
Date: Wed, 24 Jun 2020 23:21:33 +0000
Message-ID: <91277.c649123887@nixpkgs.nixlore.dev>
In-Reply-To: <91277@nixpkgs.nixlore.dev>
References: <91277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91277#issuecomment-649123887
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cool, so you think the way I've done it is fine?

I have a minor preference for keeping it always there because I like it when things break early and less variability is better for predictability but I understand Matthew’s sentiment. Especially when the breakage is not always loud and might be only discovered at runtime or during build of dependent packages. I will defer to you.

> It is a shame about libdir still having to be set. I could not set that too, and rely on the hook that moves lib64 to lib, but then there'd be an extra symlink and packages that do things to lib in installPhase would break, so I decided that was probably best always being set for CMake.

Yeah, I agree that it is always best to let the project know upfront rather than change paths behind its backs. If you wish, you can pass it just `lib` as a relative path when not building multiple outputs. But personally, I would not bother.
