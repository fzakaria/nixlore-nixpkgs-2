From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add support for Plasma Mobile
Date: Mon, 04 Oct 2021 17:41:50 +0000
Message-ID: <121345.c933708211@nixpkgs.nixlore.dev>
In-Reply-To: <121345@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345#issuecomment-933708211
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing this. Some notes:

- For some reason the brightness starts at 5%, which is too low to actually enable the display (in my case). When connected to a charger it coincidentally _barely_ shows something. For now I workaround this by doing `brightnessctl set 30%` in an ssh connection, but it's far from ideal. Dunno if there's a way to set this by default (or it could be a systemd script that runs after graphics are setup)
- I had an empty password and it couldn't handle that, after changing it to a numeric password it appears to accept it though (guess that's an upstream bug though).
- The 'normal' plasma desktop seems to work fine
- The 'mobile' plasma desktop crashed the first time I tried to use it (lots of KDE services crashed), but the second time it worked! (it might've been an issue that I started a normal desktop and then the mobile desktop again, who knows!)
- When the screen is dimmed it's unclear how it's turned back on (I set the brightness to 30% again and that worked...)
- Megapixels works (although the back camera crashes the app, but that's the same on phosh)
- Without autologin it's kinda weird that you have to login twice, once in sddm (I think), and once it asks for the 'PIN' (which is also your password).
- It doesn't seem super stable (sometimes things take exceedingly long or stuff crashes)

This seems to look better 'out of the box' than phosh, which (without the GTK patches) doesn't go fullscreen

I just discovered that I was suffering from a lack of disk space, which may have influenced some of these tests. I'll probably run this for a while and report anything special I find.

Some pictures (low quality)
![photo_2021-10-04_19-40-18](https://user-images.githubusercontent.com/9799623/135898417-69437764-7588-4c1c-b7d4-e7004fdc7c9e.jpg)
![photo_2021-10-04_19-40-33](https://user-images.githubusercontent.com/9799623/135898420-8e44778e-37bd-477a-ba3c-6486fda4237d.jpg)
![photo_2021-10-04_19-40-37](https://user-images.githubusercontent.com/9799623/135898421-1b9347d1-2daf-4bf5-aa5c-db413a1ecad8.jpg)
![photo_2021-10-04_19-40-41](https://user-images.githubusercontent.com/9799623/135898422-d5d53007-9ab0-41fe-ae9b-4b3ce0a17b2b.jpg)

In general, I think this is mostly ready for a first cut. The main concern I have is with the brightness, since that's really quite annoying.
