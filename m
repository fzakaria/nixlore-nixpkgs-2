From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.14.1 -> 0.15.0
Date: Wed, 22 Dec 2021 19:53:09 +0000
Message-ID: <151234.c999825811@nixpkgs.nixlore.dev>
In-Reply-To: <151234@nixpkgs.nixlore.dev>
References: <151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151234#issuecomment-999825811
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 ok, yeah, I was thinking of setting `wlroots = wlroots_0_14` per package instead of "globally" (which is what you meant, right?) but now I actually like your global approach more :) The packages that break with this update have a high chance to break again with wlroots 0.16 so it could make sens to select the wlroots version per package, e.g. via `wlroots = wlroots_0_15` in `all-packages.nix` to make future updates a bit easier. Anyway, I'm fine with both approaches (IMO there are advantages and drawbacks to both but I don't want to write too much about that :D).

nixpkgs-review result:
```
1 package added:
wlroots_0_15 (init at 0.15.0)

2 packages updated:
fnott qt-video-wlr

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/rev-ee39a36b58fafe0b6dfc57960e96f40abab6b428/build.nix
3 packages built:
fnott qt-video-wlr wlroots_0_15
```

Should be good to go then :)

PS: I split the changes into two commits to make it easier to review/track via the Git history (otherwise Git should determine that default.nix was renamed to 0.14.nix and it'll be more difficult to see the changes from 0.14 -> 0.15).
