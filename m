From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 03 Mar 2024 16:53:57 +0000
Message-ID: <248547.c1975228807@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1975228807
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is, wouldn't setting LD_FALLBACK_PATH cause binaries provided by the OS to load Nix libraries as well

Just checked how `apt-get` looks like on Debian 12: it doesn't have a DT_RUNPATH set, so it appears to look up its dependencies from the default directories `/usr/lib` & `/lib`. From my understanding, we'd indeed inject Nix provided libraries into processes that start a binary from the host distro which seems problematic in the non-NixOS case. Am I understanding this correctly?

And I agree, that seems like an issue to me.
