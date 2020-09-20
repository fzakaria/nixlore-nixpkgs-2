From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking GNOME 3.38 update in September
Date: Sun, 20 Sep 2020 19:24:43 +0000
Message-ID: <95248.c695825599@nixpkgs.nixlore.dev>
In-Reply-To: <95248@nixpkgs.nixlore.dev>
References: <95248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95248#issuecomment-695825599
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to figure out how to get rid my gdm / gnome-session hacks so thankfully it turns out they aren't necessary.

Just another few notes after updating to 3.38:

- `nautilus` and `gnome-music` both need `tracker{,-miners}-3`, this includes both libraries and the runtime services
  - `gnome-music` also needs tracker-3 grilo plugin, and `grilo-plugins` can't build tracker-2 and tracker-3 plugins at the same time
  - not everything upgraded to tracker-3 so this may require both versions (including NixOS modules) + another build of `grilo-plugins` (though I can't say I looked into this too deeply)
