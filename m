From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: add support for GTK2
Date: Tue, 18 Jan 2022 02:24:21 +0000
Message-ID: <155396.c1015014917@nixpkgs.nixlore.dev>
In-Reply-To: <155396@nixpkgs.nixlore.dev>
References: <155396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155396#issuecomment-1015014917
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm apprehensive about this. GTK2 is..., well GTK2. As long as we have the dependencies packaged, I don't see an issue with adding support for it, but it absolutely should not be the default.

I don't think we as downstream should decide this unless we had a stronger argument (i.e.: we want to remove all support for GTK2). This is an upstream decision and we should follow them.

> Imo, it should be the other way around:
> 
> ```
> audacious = libsForQt5.callPackage ../applications/audio/audacious { enableGTK = false; };
> audaciousGtk2 = libsForQt5.callPackage ../applications/audio/audacious { };
> ```

I don't think so. Adding yet another alias to the package would just increase our `all-packages` even more. We already have plenty of aliases already (it is not like we can simply remove `audaciousQt5`.

Also, it is not like `audacious` drops Qt5. It supports both (I tested).

> The project has stated that their intended goal is Qt, so let's not confuse users: https://redmine.audacious-media-player.org/boards/1/topics/1269

This link is from 7 years ago, and they made explicitly here that GTK2 will still being supported: https://audacious-media-player.org/news/45-audacious-4-0-released. The fact that dual builds were added on the last release (this was not new) shows that upstream still cares about GTK2.
