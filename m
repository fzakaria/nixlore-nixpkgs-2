From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Mon, 29 Mar 2021 19:28:13 +0000
Message-ID: <115368.c809649616@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-809649616
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance, it seems no `.so` are missing. All ENOENT end up being resolved a few moments after.

Though it's looking through icons and can't find any. On a whim I tried

```
XDG_CURRENT_DESKTOP="gnome" result/bin/angelfish
```

And *some* icons are showing! In my session it's defaulting to `XDG_CURRENT_DESKTOP=xfce4`. Unsetting it and launching angelfish gives me the same results as using `XDG_CURRENT_DESKTOP="gnome"`. Using `XDG_CURRENT_DESKTOP="foobarbaz"` gives me the same as using `xfce4`.

Is it the accepted and normal behaviour for Plasma apps to be all wonky under these conditions? Is it an upstream problem with kirigami or the specific app?

Testing against `dolphin` (the file manager) I can see that unsetting `XDG_CURRENT_DESKTOP` gives me the same result as using `gnome`, and garbage input gives me a *working* result seemingly using appropriate theming for icons. I tried using all the same (propagated) buildInputs to see if any of them would end up propagating some required implicit environment and it's not the case.

I can't seem to find any broken widgets anymore in the apps I packaged, maybe it's because since I found them initially I learned about qmlcache and had some bad cache. So maybe in the end it's all about icons not being found?

* * *

EDIT: I see it is looking through different store paths for icons. but always at `$out/share/icons/hicolor/`.

 - `/nix/store/a1gz9ddn0lsphnvv187lq7smnd9xdyj3-hicolor-icon-theme-0.17/share/icons/hicolor`
 - `/nix/store/psg85a9xmna7zn8n917iwfhvr2g7vw8n-breeze-icons-5.79.0/share/icons/hicolor`

So I now assume this is a normal behaviour, though unintuitive. With `gnome` things it looks under Adwaita too.

Though it seems weird to me how it looks through the breeze icon theme output, but only for hicolor. ¯\\\_(ツ)_/¯
