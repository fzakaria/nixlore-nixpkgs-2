From: "ar7eniyan" <ar7eniyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator profiling tools missing `perfparser`
Date: Sat, 14 Jun 2025 21:16:48 +0000
Message-ID: <107585.c2973238704@nixpkgs.nixlore.dev>
In-Reply-To: <107585@nixpkgs.nixlore.dev>
References: <107585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107585#issuecomment-2973238704
X-GitHub-Login: ar7eniyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current version from `master` (16.0.2), the `perfparser` executable gets placed into `$out/libexec/qtcreator/`, so it's not available in `${lib.getBin perf}/bin` (and perhaps never was). The issue is still relevant. A simple fix would be to just replace the second path with the first.

Reference: https://github.com/NixOS/nixpkgs/blob/08379a7f9fbabd310d195fcb58583a8ccd4ff917/pkgs/development/tools/qtcreator/default.nix#L88
