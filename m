From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 28 Jan 2022 00:09:19 +0000
Message-ID: <122420.c1023756108@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1023756108
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, note to @alyssais and @domenkozar -- once this eventually lands upstream this will be blocked by #101229. Per https://lists.gnu.org/archive/html/qemu-devel/2021-11/msg04959.html, the `utimensat` compatibility fallback is not going to be present in the v3 I submit. This (plus Cocoa compatibility) are two issues I've run into so far trying to develop this patch inside a `nix-shell $NIXPKGS -A qemu`. I've had to drop back to homebrew to get Cocoa + the newer SDK. If the new SDK isn't here by whatever QEMU release this ends up in, nix will need to patch `utimensat` back in until that lands.
