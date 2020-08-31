From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Mon, 31 Aug 2020 19:01:32 +0000
Message-ID: <89118.c683969466@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-683969466
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Pacman99, thanks for your work. I couldn't wait for this to be merged and built your expression locally without modifications. 

Everything works fine with an exception of notifications with icons, e.g. Spotify.
![image](https://user-images.githubusercontent.com/13085275/91755925-d13ff080-ebc3-11ea-92c5-f3acba32f234.png)
Please notice the Spotify icon.

`deadd-notification-center` produces the following warning:
```
(deadd-notification-center:11100): Gtk-WARNING **: 19:23:31.432: Could not find the icon 'spotify-client-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
```

Manually adding the `nixpkgs.hicolor-icon-theme` fixes the issue:
![image](https://user-images.githubusercontent.com/13085275/91755594-47902300-ebc3-11ea-84e4-1a1b67d8b884.png)

I'm very new to Nix/NixOS, but my thinking is that this `hicolor` theme should be a build input. Similar situation was encountered in the Network Manager Applet https://github.com/NixOS/nixpkgs/issues/32730 and was resolved by this [PR](https://github.com/NixOS/nixpkgs/pull/51323).
