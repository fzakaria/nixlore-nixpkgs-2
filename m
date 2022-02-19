From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-rime: nonexistent config file
Date: Sat, 19 Feb 2022 03:44:47 +0000
Message-ID: <160682.c1045678145@nixpkgs.nixlore.dev>
In-Reply-To: <160682@nixpkgs.nixlore.dev>
References: <160682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160682#issuecomment-1045678145
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry thanks for your reply

I checked `~/.config/ibus/rime`, there are both `user.yaml` and `installation.yaml`, but `~/.local/share/fcitx5/rime` only has `installation.yaml`:

```console
~/.c/i/rime $ ls
build  installation.yaml  luna_pinyin.userdb  user.yaml
~/.c/i/rime $ ls ~/.local/share/fcitx5/rime/
build  installation.yaml
```

run fcitx5 from shell:

```console
I2022-02-19 11:32:47.734216 instance.cpp:1394] Override Enabled Addons: {}
I2022-02-19 11:32:47.734246 instance.cpp:1395] Override Disabled Addons: {}
I2022-02-19 11:32:47.738946 addonmanager.cpp:191] Loaded addon xcb
I2022-02-19 11:32:47.740598 addonmanager.cpp:191] Loaded addon quickphrase
I2022-02-19 11:32:47.740928 addonmanager.cpp:191] Loaded addon imselector
I2022-02-19 11:32:47.744039 addonmanager.cpp:191] Loaded addon keyboard
I2022-02-19 11:32:47.745251 addonmanager.cpp:191] Loaded addon luaaddonloader
I2022-02-19 11:32:47.746519 addonmanager.cpp:191] Loaded addon dbus
I2022-02-19 11:32:47.748425 addonmanager.cpp:191] Loaded addon fcitx4frontend
I2022-02-19 11:32:47.749709 addonmanager.cpp:191] Loaded addon imeapi
I2022-02-19 11:32:47.752833 addonmanager.cpp:191] Loaded addon ibusfrontend
I2022-02-19 11:32:47.754292 addonmanager.cpp:191] Loaded addon xim
E2022-02-19 11:32:47.755005 waylandmodule.cpp:162] Failed to open wayland connection
I2022-02-19 11:32:47.755017 addonmanager.cpp:191] Loaded addon wayland
I2022-02-19 11:32:47.755620 addonmanager.cpp:191] Loaded addon dbusfrontend
I2022-02-19 11:32:47.756402 addonmanager.cpp:191] Loaded addon clipboard
I2022-02-19 11:32:47.756896 addonmanager.cpp:191] Loaded addon unicode
I2022-02-19 11:32:47.757567 addonmanager.cpp:191] Loaded addon waylandim
I2022-02-19 11:32:47.759512 addonmanager.cpp:191] Loaded addon pinyinhelper
I2022-02-19 11:32:47.775806 inputmethodmanager.cpp:198] Found 697 input method(s) in addon keyboard
I2022-02-19 11:32:47.788673 addonmanager.cpp:191] Loaded addon kimpanel
I2022-02-19 11:32:47.803380 addonmanager.cpp:191] Loaded addon classicui
I2022-02-19 11:32:47.804095 addonmanager.cpp:191] Loaded addon notificationitem
I2022-02-19 11:32:47.805141 addonmanager.cpp:191] Loaded addon notifications
I2022-02-19 11:32:47.809612 addonmanager.cpp:191] Loaded addon rime
I2022-02-19 11:32:47.813062 kimpanel.cpp:117] Kimpanel new owner
```

I copied `user.yaml` and `installation.yaml` to `~/.loacl/share/fcitx5/rime`, rime's error log changed:

```console
Log line format: [IWEF]yyyymmdd hh:mm:ss.uuuuuu threadid file:line] msg
W20220219 11:40:20.576237 25442 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/build/default.yaml'.
W20220219 11:40:20.576247 25438 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/build/default.yaml'.
W20220219 11:40:20.577502 25442 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/default.custom.yaml'.
E20220219 11:40:20.578608 25442 deployment_tasks.cc:212] missing input schema: luna_pinyin
W20220219 11:40:20.578673 25442 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/build/luna_pinyin.schema.yaml'.
E20220219 11:40:20.578684 25442 deployment_tasks.cc:212] missing input schema: cangjie5
W20220219 11:40:20.578694 25442 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/build/cangjie5.schema.yaml'.
W20220219 11:40:20.599881 25438 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/build/luna_pinyin.schema.yaml'.
```
