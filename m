From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Thu, 23 Feb 2023 21:38:27 +0000
Message-ID: <216864.c1442464933@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1442464933
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I just observed that `separateDebugInfo` behaves differently on Darwin -- it doesn't even produce the `.debug` output like it does on Linux! Not sure how to make a wrapper under such condition.

Yes, it won't be possible to have that wrapper on macOS, see #203380.

> @veprbl Yes. It would be something like `root-debug` aside from 'root'.

I don't even see a need for the wrapper. You could add a hook in nix-support into `root.debug` to set NIX_DEBUG_INFO_DIRS.
