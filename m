From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: add support for GTK2
Date: Tue, 18 Jan 2022 01:14:32 +0000
Message-ID: <155396.c1014988082@nixpkgs.nixlore.dev>
In-Reply-To: <155396@nixpkgs.nixlore.dev>
References: <155396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155396#issuecomment-1014988082
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm apprehensive about this. GTK2 is..., well GTK2. As long as we have the dependencies packaged, I don't see an issue with adding support for it, but  it absolutely should not be the default.

Imo, it should be the other way around:

```
audacious = libsForQt5.callPackage ../applications/audio/audacious { enableGTK = false; };
audaciousGtk2 = libsForQt5.callPackage ../applications/audio/audacious { };
```

The project has stated that their intended goal is Qt, so let's not confuse users:
https://redmine.audacious-media-player.org/boards/1/topics/1269
