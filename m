From: "valodzka" <valodzka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Debian package states that sandbox must equal false for it to work on Debian but issue does not exist
Date: Thu, 16 May 2024 10:35:11 +0000
Message-ID: <250382.c2114849128@nixpkgs.nixlore.dev>
In-Reply-To: <250382@nixpkgs.nixlore.dev>
References: <250382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250382#issuecomment-2114849128
X-GitHub-Login: valodzka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some research, I found that sandboxing works differently on Debian than on NixOS because NixOS includes `/bin/sh` in the sandbox, while Debian does not. Adding a static BusyBox to nix.conf (`extra-sandbox-paths = /bin/sh=/bin/busybox`) resolved all the issues I encountered. Now, all packages I checked work on Debian with sandboxing.
