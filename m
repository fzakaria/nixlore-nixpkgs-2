From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Phosh does not start g-s-d
Date: Wed, 19 May 2021 22:00:54 +0000
Message-ID: <123735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phosh does not have g-s-d available, resulting in the inability to change the screen brightness using the slider in the top bar. The following error is logged:

```
Failed to start org.gnome.SettingsDaemon.Power.service: Operation refused, unit org.gnome.SettingsDaemon.Power.service may be requested by dependency only (it is configured to refuse manual start/stop).
```

It appears that since we use systemd for gnome-session, it does not start g-s-d:

```
May 19 21:30:53 nixos gnome-session-binary[1184]: gnome-session-binary[1184]: DEBUG(+): app /org/gnome/SessionManager/App7 is disabled by X-GNOME-HiddenUnderSystemd
May 19 21:30:53 nixos gnome-session-binary[1184]: gnome-session-binary[1184]: DEBUG(+): GsmManager:	ID: /org/gnome/SessionManager/App7	app-id:org.gnome.SettingsDaemon.Power.desktop	is-disabled:1	is-conditionally-disabled:0
```

Maybe we need to start phosh using systemd too. There is a [service upstream](https://source.puri.sm/Librem5/phosh/-/blob/b2e68d269bb58f53e3b3bb690abe3b803a6c9535/data/phosh.service).

Though for GNOME Shell, g-s-d is started by `gnome-session@gnome.target` and I see no such `Wants` in the upstream `phosh.service`. Perhaps we would need to add `Wants` that mirror the `RequiredComponents` from `phosh.session`.

cc @zhaofengli @dotlambda @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123735
