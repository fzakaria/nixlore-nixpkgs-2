From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zim: 0.74.2 -> 0.74.3
Date: Tue, 13 Sep 2022 20:42:57 +0000
Message-ID: <186657.c1245935017@nixpkgs.nixlore.dev>
In-Reply-To: <186657@nixpkgs.nixlore.dev>
References: <186657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186657#issuecomment-1245935017
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fail for me with an

```
Traceback (most recent call last):
  [...]
    assert Gtk
AssertionError
```

Gtk is not found.

Fixed by disabling dontWrapGApps. Might submit a PR at some point.

It seems that `makeWrapperArgs+=("''${gappsWrapperArgs[@]}")` is not completely equivalent to wrapGAppsHook effect.
