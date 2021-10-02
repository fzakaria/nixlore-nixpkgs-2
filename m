From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GNOME_Tweaks_=E2=80=9CSuspend_when_lid_is_closed=E2=80=9D_b?= =?utf-8?q?roken?=
Date: Sat, 02 Oct 2021 05:02:24 +0000
Message-ID: <136066.c932682916@nixpkgs.nixlore.dev>
In-Reply-To: <136066@nixpkgs.nixlore.dev>
References: <136066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136066#issuecomment-932682916
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, the setting creates `~/.config/autostart/ignore-lid-switch-tweak.desktop` which contains a store path, which might break on garbage collection.

in the built package this is in `lib/python3.9/site-packages/gtweak/tweaks/tweak_group_general.py`

```
        self._dfile = AutostartFile(None,
                                    autostart_desktop_filename = "ignore-lid-switch-tweak.desktop",
                                    exec_cmd = self._inhibitor_path)
```
