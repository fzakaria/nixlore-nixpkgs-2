From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce the closure size of various qt6 packages
Date: Sat, 31 Dec 2022 10:09:12 +0000
Message-ID: <208440.c1368194962@nixpkgs.nixlore.dev>
In-Reply-To: <208440@nixpkgs.nixlore.dev>
References: <208440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208440#issuecomment-1368194962
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some cases I addressed the `__FILE__` issues (via `assert` or similar) by injecting `#line` directives, e.g. in
https://github.com/NixOS/nixpkgs/blob/2ccc3219c54e3c62c2bb3122b1c651c607029d0b/pkgs/servers/x11/xorg/overrides.nix#L884

EDIT: the advantage is that the headers are modified, so you don't need to touch the build process of anyone using them during build.
