From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitMinimal: build without gettext
Date: Sat, 12 Dec 2026 22:50:23 +0000
Message-ID: <598661.c7661454657@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661#issuecomment-7661454657
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212225023.CUWtfEQlmgHmPP0xyeGzBO8JSC1rVr980THGbgHbtBA@z>

...oh dear. Turns out we're building gitk and git-gui as part of even the minimal build, then just deleting the executables. And removing gettext causes the git-gui build to fail: git-gui will look for gettext and fall back to a tclsh script if it can't find it, hence my confusion about the error message. We _should_ be setting `NO_TCLTK` if we don't have `guiSupport` enabled, so those executables don't get created in the first place.
