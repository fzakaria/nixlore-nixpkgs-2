From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Fri, 03 Feb 2023 14:26:54 +0000
Message-ID: <213845.c1415944468@nixpkgs.nixlore.dev>
In-Reply-To: <213845@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#issuecomment-1415944468
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v3:

- Don't try to pass -j$NIX_BUILD_CORES to meson test, as it does not support it.

- Pass --no-rebuild to meson test and meson install, to avoid rerunning Ninja, which will never have any work to do.
