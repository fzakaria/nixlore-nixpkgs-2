From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Sun, 22 May 2022 01:06:02 +0000
Message-ID: <120352.c1133793944@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-1133793944
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put another PR #173937 with the help of Matrix server people. I used #171678 as a basis (which didn't build for me because of the hardcoded gio path) and made some fixes, namely:
- bumped the version so that the gio would no longer be hardcoded
- added gtest support, so that the package now runs the upstream's unit test suite when building
- replaced the git submodules approach with hand-patching, which allows us to reuse the existing gtest package
- added optional flags: Bash completion, AWS addon and not-building-debug-suite

I also tried to make sure there are no useless dependencies in the build, and I think I did a good job at that. Left some comments for the packaging to be easier to understand. Feel free to try it out!
