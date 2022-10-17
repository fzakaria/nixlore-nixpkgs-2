From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Mon, 17 Oct 2022 05:12:04 +0000
Message-ID: <195416.c1280296527@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1280296527
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why have you added the kbd package to the deps of framebuffer menu? For
> openvt and chvt the script is explicitly using busybox, or is there
> another occasion where it's needed that I'm missing?

I wasn't aware of busybox dependency and picked up kbd for them following Alpine.  With busybox added I assume kbd can be removed.

> I don't like the fact that menuChoice is being passed in as a string,
> is there a "safer" way of doing this, such as, speaking in terms of
> traditional programming "defining an enum" which contains all possible
> options?

I don't think there exist an enumeration type, though I am not nix expert.  The map however does limit all possible choices, and nix even provide suggestions upon typos.

> i don't like the fact that apparently `menuChoice` is mutually exclusive. We don't provide proper support for use cases where i.e. the user want's to use both dmenu and
bemenu.

People wanting that, if any, can drop into nix shells, which is not convenient, but I suggest not letting perfect be the enemy of good and solve that when someone with such use case actually asks for it.
