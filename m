From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stretchly is out of date
Date: Thu, 15 Apr 2021 07:20:42 +0000
Message-ID: <119283.c820182533@nixpkgs.nixlore.dev>
In-Reply-To: <119283@nixpkgs.nixlore.dev>
References: <119283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119283#issuecomment-820182533
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Firstly, thanks for your help on this relatively minor issue slightly_smiling_face

Appreciate it :).

> Fair enough, though I do find it useful to be able to click "Pause Breaks" > x hours in particular. 

It's far from ideal and although I don't use tray, I agree that the tray icon should work as it is generally very useful for the majority of people.

> Yes, I'm using GNOME 3.36.5 with the defaults that come with 20.09 (which is Wayland too as far as I'm aware).

Huh, me too (GNOME 3.36.5 + Wayland). I'm running latest stable though 
```
 - host os: `Linux 5.4.109, NixOS, 20.09.3824.dec334fa196 (Nightingale)`
```

I've even tried the latest unstable, works fine there, too:
```
 - host os: `Linux 5.10.27, NixOS, 21.05pre282432.311ceed827f (Okapi)`
```

> By this ^ do you mean the icon was working with 1.5.0?

Yes. Using the very same extension (enabled through `Tweaks`) on stable works for me (for both 1.2.0 and 1.5.0).

> It still does not show the icon slightly_frowning_face. It does show the UI the first time it runs (to choose language etc) but after that is done and closed there is no UI or icon.

Alright, works the same for me. I thought there might have been some local differences there.

Moreover, I looked at https://github.com/hovancik/stretchly/issues/849 but building the app with `libappindicator` in `buildInputs` doesn't seem to alter the behavior and it seems that `libappindicator` is needed only for Unity (as stated in lib description).

Have you tried to build and install a version with `libappindicator` (though I doubt this will help, the problem is most likely elsewhere)?
```
{
,stdenv
...
, libappindicator
...
stdenv.mkDerivation rec {
...
  buildInputs = [ libappindicator ];
```

I'm sorry, I've tried everything I could think of but I can't seem to reproduce the issue on current stable nor unstable.
