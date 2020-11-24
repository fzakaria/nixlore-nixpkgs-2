From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Tue, 24 Nov 2020 17:02:38 +0000
Message-ID: <97702.c733111191@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733111191
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give some examples of the things you can't do with them, but where systemd.tmpfiles.rules isn't sufficient, and you need the composability of what this PR introduced?

The current implementation of `systemd.tmpfiles.rules` is almost sufficient, but personally, I experience a conflict with a nixos service I enable + some extra rules I write for the same directories the service enables. I gave more details of my setup in https://github.com/NixOS/nixpkgs/pull/97702#pullrequestreview-487222210 and the problem with it. The current version of it is in:

https://gitlab.com/doronbehar/nixos-configs/blob/master/mpd.nix#L67-79

With this, plus `services.mpd.enable = true;` I get a warning from systemd on every activation:

```
/etc/tmpfiles.d/00-nixos.conf:71: Duplicate line for path "/var/lib/mpd/playlists", ignoring.
```

Luckily the line that is ignored is the line that gets written because of the nixpkgs' mpd service, and not my own, so I get the behavior I want, but that's not ideal IMO.

------

In general, what (upstream) tmpfiles can do that StateDirectory and friends can't is to set advanced permissions on the directories. I need these special permissions so that syncthing and mpd which are on part of the same unix group on my machine and they share directories among each other. I also come and go in these directories manually and I need the permissions there to have the acl attributes I want. These are also directories that should survive boots as they have precious data like my music library etc.
