From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openexr_3: init at 3.0.5
Date: Mon, 16 Aug 2021 12:22:38 +0000
Message-ID: <130150.c899467500@nixpkgs.nixlore.dev>
In-Reply-To: <130150@nixpkgs.nixlore.dev>
References: <130150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130150#issuecomment-899467500
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break freeimage: https://src.fedoraproject.org/rpms/freeimage/commits/rawhide

When I tried building freeimage on the branch, it tried building GCC and a whole lot of other things on my machine, so I cancelled the build.

I'll try rebasing the patch on an older nixpkgs to potentially fix freeimage, but if you look at the breakage, it's things like headers moving around. This will likely break a lot of packages.

We could potentially make an `openexr3-compat` derivation, that e.g. includes headers from both `openexr3` and `imath`.
