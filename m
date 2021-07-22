From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 22 Jul 2021 13:08:44 +0000
Message-ID: <130380.c884898169@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-884898169
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does work when started from terminal or application menu. the issue only happens when started from dock

I think c2f9c3e4b3e7f726f86e5ed156e2360801262c7d can solve this, please test :-)

> The nixos logo is still missing here.

I think the work is done by [this line of code](https://github.com/elementary/switchboard-plug-about/blob/f1eb35b09ae7a90d2c1602f257ddd00a36910818/src/Views/OperatingSystemView.vala#L37) in `src/Views/OperatingSystemView.vala`:
```vala
var logo_icon_name = Environment.get_os_info ("LOGO");
```
According to [valadoc](https://valadoc.org/glib-2.0/GLib.Environment.get_os_info.html), `Environment.get_os_info` will get information from `/etc/os-release`.
There should be something like this in `/etc/os-release`:
```
LOGO="nix-snowflake"
```
So there should be some images in that name on the system, I think `nixpkgs.nixos-icons` can provide such image, which I guess should be preinstalled no matter you are using Pantheon or not. I think this problem isn't specific to this desktop, you can try GNOME control center -> About and see if the problem still exist.

![2021-07-22 20-54-21 的屏幕截图](https://user-images.githubusercontent.com/20080233/126643897-010c7cb1-71e5-40f4-be5d-8f09a9e7dce7.png)

> The nixos logo is not centered in the circle. Not sure if there is anything we can do.

In fact, I want to push a patch tomorrow changing [these two lines](https://github.com/elementary/switchboard-plug-about/blob/master/src/Views/OperatingSystemView.vala#L68-L69) to:
```vala
logo_overlay.add (icon);
```
I guess this can remove the circle directly, see below screenshots for reference.

> It should use the `PRETTY_NAME` from `/etc/os-release` for the version.

[It seems that they are not using it on purpose](https://github.com/elementary/switchboard-plug-about/blob/f1eb35b09ae7a90d2c1602f257ddd00a36910818/src/Views/OperatingSystemView.vala#L71-L76), I try to patch this (downstream) tomorrow.

P.s.: Shall I slice the `PRETTY_NAME` string (`NixOS 21.11 (Porcupine)`) to make only `NixOS` bold? I think we can do the slice and display `PRETTY_NAME` when the prefix of the `PRETTY_NAME` is `NixOS ` (with a trailing space) and use the upstream way `NAME` + `VERSION` otherwise.
```vala
var pretty_name = "<b>%s</b> %s".printf (
    Environment.get_os_info (GLib.OsInfoKey.NAME),
    Environment.get_os_info (GLib.OsInfoKey.VERSION)
);

if (Environment.get_os_info (GLib.OsInfoKey.PRETTY_NAME)[0:6] == "NixOS ") {
    pretty_name = "<b>%s</b> %s".printf (
        Environment.get_os_info (GLib.OsInfoKey.PRETTY_NAME)[0:5],
        Environment.get_os_info (GLib.OsInfoKey.PRETTY_NAME)[6:]
    );
}
```
![](https://user-images.githubusercontent.com/20080233/126657231-b128444d-ffef-49e5-b27b-9fdf5089ce6a.png)

Of course displaying the whole string in bold as it already looks good and we don't need to do extra if-else for non-NixOS users (I guess).
```vala
var pretty_name = "<b>%s</b>".printf (
    Environment.get_os_info (GLib.OsInfoKey.PRETTY_NAME)
);
```
![屏幕截图 2021-07-22 22 38 59](https://user-images.githubusercontent.com/20080233/126657913-5d87f2c4-344a-49f6-902b-db98c0fc8601.png)

> Chromium is not showing text on some pages, e.g. github. Can you reproduce that? Firefox and elementary Web works.

I can reproduce this and some NixOS users I know are also encountering this issue. I guess it should be something related to `fontconfig` update (but not this PR) that cause the problem. I just rebased this branch to latest `master`, I will test if the problem still exist tomorrow. :-)

> Camera is not found in Camera program.

My camera doesn't work on my laptop and so all I see is:

![](https://user-images.githubusercontent.com/20080233/126646608-c0bf0d55-7d2c-4d6a-b961-1a7ac5bc38c3.png)

Have no idea how to fix that yet. :-(

> In settings Desktop -> Appearance -> Dyslexia-friendly text the fon't does not change a lot. Is the fon't missing?

Yes, thanks for letting me know :-) According to [this](https://github.com/elementary/switchboard-plug-pantheon-shell/blob/master/src/Views/Appearance.vala#L32-L34), I will add `nixpkgs.open-dyslexic` as a preinstalled font later.

> Also, please add release notes. Something like "Updated Pantheon desktop to version 6" is enough. See how it's done for GNOME.

Will do that tomorrow :-)

Update: Release note and `nixpkgs.open-dyslexic` added.

Update 2: Patches for `switchboard-plug-about` added.
