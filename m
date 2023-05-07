From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Simpler pure nixpkgs
Date: Sun, 07 May 2023 08:59:49 +0000
Message-ID: <223545.c1537363274@nixpkgs.nixlore.dev>
In-Reply-To: <223545@nixpkgs.nixlore.dev>
References: <223545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223545#issuecomment-1537363274
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, let me quickly unroll a few thoughts and see where we agree.

1. Having the same function signature for the pure and impure functions is a nice property. It makes it easier to swap one for the other.
2. Now the impure entrypoint is purely about injecting impure variables, no mixed concern.
3. Calling nixpkgs with `{ inherit system; }` is the common case. Typing `{ localSystem = { inherit system; }; }` is more complicated. That's what I meant by simplifying, making it easier for the user by optimizing for the common case.
4. The reality is that flakes will be around for a while now, and they solidify the position of the system tuple (sorry).

I just really care about the usability of the user in that scenario.

Another variation might be to allow `localSystem` and `crossSystem` to also take strings. And then either deprecate the `system` entirely, or clarify that system is `localSystem` and deprecate the latter.
