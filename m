From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi 1.4.1 fails to build on darwin arm64
Date: Mon, 11 Jul 2022 12:02:10 +0000
Message-ID: <180308.c1180324293@nixpkgs.nixlore.dev>
In-Reply-To: <180308@nixpkgs.nixlore.dev>
References: <180308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180308#issuecomment-1180324293
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> current_theme and default_formats are both declared as extern in themes.h and defined exactly once (in themes.c), do you have any deeper insight why this code would fail to link?

Yes, the one definition rule is obeyed. But the global variables do not have initializers, and they are compiled as COMMON symbols. And the linker has some strange behavior with regard to them when the archive (.a) is passed to the linker.
