From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: polkit now accesses guarded `system.stateVersion` attribute
Date: Mon, 27 Feb 2023 19:05:27 +0000
Message-ID: <218654.c1446896146@nixpkgs.nixlore.dev>
In-Reply-To: <218654@nixpkgs.nixlore.dev>
References: <218654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218654#issuecomment-1446896146
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * roll back the the `stateVersion` access guard and hardcode the stateVersion to `"23.05"`

This is not good, because the `stateVersion` will be wrong or out of date.

> * evaluate whether the polkit changes are really necessary

I don't understand why it wasn't an automatic migration.

> * not use polkit (sounds unreasonable)

I don't know. What does `polkit` add to a simple builder VM? The module has an `enable` option, so it seems as if we can do without.
