From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkbvalidate doesn't really validate model/layout very well
Date: Fri, 22 Jul 2022 08:51:31 +0000
Message-ID: <182408.c1192339441@nixpkgs.nixlore.dev>
In-Reply-To: <182408@nixpkgs.nixlore.dev>
References: <182408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182408#issuecomment-1192339441
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xkbvalidate uses [`xkb_keymap_new_from_names`](https://xkbcommon.org/doc/current/group__keymap.html#ga502717aa7148fd17d4970896f1e9e06f) to check whether the passed values are correct. ~It does this by checking each value one by one, so that could be a theory why it succeeds in your case.~ Never mind, it does check all values one by one and then all together in one go.

@grahamc: I can't check this right now, but what error are you getting in your X log?
