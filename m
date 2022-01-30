From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't assert for hardened malloc, use scudo instead
Date: Sun, 30 Jan 2022 20:22:30 +0000
Message-ID: <157430.c1025223001@nixpkgs.nixlore.dev>
In-Reply-To: <157430@nixpkgs.nixlore.dev>
References: <157430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157430#issuecomment-1025223001
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be clear: we're *very* unsure this is the right solution. other memory allocators are also broken, so falling back to scudo can still cause some systems to fail to build. the mechanism by which this overrides the malloc implementation is also pretty ad-hoc and should probably be formalized somewhat, but no idea how that would even look (just adding it as an option to `systemd.services` probably won't be a good idea, since client utilities may *also* fail with overriden malloc, or fail differently)
