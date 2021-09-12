From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 14:47:08 +0000
Message-ID: <126289.c917650448@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-917650448
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure: these are `setcap` wrappers and the original `security.wrapper` logic made these `root:root`.
> So, they're not defaulting to `nobody:nogroup`

Ok that makes sense, thanks!

> but I'm not sure that `root:root` is what you need.

I thought `root:root` is required for capabilities? I could be wrong though. Thoses processes will still start as your current user & group since the `setuid` & `setgid` options won't be applied.
