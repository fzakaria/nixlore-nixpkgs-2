From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 21 Jan 2021 12:32:34 +0000
Message-ID: <100655.c764612195@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-764612195
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case this is confusing, as our bwrap passes /nix through, anything that runs on "bare" NixOS will also run in the bwrap. In other words, Steam does not need to do anything special to launch pressure-vessel, for example, there's no need to "escape" the bwrap.

That's what I would have expected too. I would have expected that once you're in the Steam bwrap environment, there is no way to trick Steam into "escaping" from the FHS-like namespace to run pressure-vessel-wrap, and also no reason why you would want to? I would have expected that you would just want to let pressure-vessel create a new, conceptually "smaller" bwrap environment inside that one, like this:

```
NixOS host
  init, desktop environment, etc.
    /-- bwrap -----------------------------
    | Hybrid FHS-like Nix environment designed to run Steam
    | steam
    |   steam.sh
    |     ...
    |       pressure-vessel-wrap
    |         /-- bwrap -------------------
    |         | Steam Runtime 2 'soldier', plus NixOS gfx drivers
    |         | pressure-vessel-adverb
    |         |   proton
    |         |     ...
    |         |       the actual game
```

For Flatpak, you can't do that because Flatpak doesn't allow nesting containers (hence the work I'm having to do to get two containers side-by-side), but for plain bwrap invocations that are not trying to act as a security boundary, it should work fine?
