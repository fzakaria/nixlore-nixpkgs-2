From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: fix wayland build
Date: Fri, 21 Oct 2022 06:55:55 +0000
Message-ID: <196897.c1286537782@nixpkgs.nixlore.dev>
In-Reply-To: <196897@nixpkgs.nixlore.dev>
References: <196897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196897#issuecomment-1286537782
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, let's just drop the top-level package. I added it because I didn't expect upstream to make it a unified build. We can keep requiring the override for now, and when a new release is made, add a second one for X11 support, and then both on by default.
We could also provide a wrapper script to select the right binary (upstream appears to check for `$WAYLAND_DISPLAY` although that's mildly incorrect).
