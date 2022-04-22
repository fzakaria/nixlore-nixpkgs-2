From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Fri, 22 Apr 2022 16:28:08 +0000
Message-ID: <169316.c1106674921@nixpkgs.nixlore.dev>
In-Reply-To: <169316@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#issuecomment-1106674921
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I haven't tried the official fix yet, but I did apply an equivalent fix locally and everything seems to be working well.

> I can add it while we are at it but it could break more than it fixes.

Even in that case, fixes should be applied to both `bin/emacs` and `Applications/Emacs.app/Contents/MacOS/Emacs` because the Darwin package includes both. Applying changes unevenly would mean that Emacs would behave differently depending on whether it was launched through the desktop or the command line.
