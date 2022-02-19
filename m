From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-rime: nonexistent config file
Date: Sat, 19 Feb 2022 04:27:12 +0000
Message-ID: <160682.c1045729835@nixpkgs.nixlore.dev>
In-Reply-To: <160682@nixpkgs.nixlore.dev>
References: <160682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160682#issuecomment-1045729835
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>
> run fcitx5 from shell:

These infomation are useless. Running fcitx5 with `--verbose` and its arguments, you can check pressed keys, loading addons switching input methods and so on.

In your case, it seems that rime is loaded correctly.

> I copied user.yaml and installation.yaml to ~/.loacl/share/fcitx5/rime, rime's error log changed:

These files are not very important for rime. For your warning messages, `cangjie5` and `luna_pinyin` are the default schemas in librime. If there is no `default.custom.yaml` or things like that, librime will built one with its default config and put into `~/.local/share/fcitx5/rime/build`. The next time you start fcitx5, these files exist and the warning will not be shown again.

Now, your problem is the warnning is shown, and you cannot use rime. Right?
The above messages are warnning instead of error. So they are not the reasons why rime cannot work. As I replied, on my machine, if missing config file, the default one will be used to build and fcitx5-rime can work with the builtin schemas (luna_pinyin and cangjie5).

Could you check these:
- After warnning, does `~/.local/share/fcitx5/rime/build/...` exist and is its content correct. (It may be long. You are a rime user and I think you know whether it is as your expection.)
- is there a notification about `rime is under maintance ...` when you start fcitx5 at first time or there is no `~/.local/share/fcitx5/rime/build`.
- After the above notification, `Rime is ready` should be notified. And now, rime can be worked. Before this, rime is under maintance. If there is error during building, it will show a notification about error and its log file.
- If there is no above notification, rime may not be started by fcitx5. This means you doesn't switch to rime input method. Or your notification system (org.freedesktop.Notifications) is broken.
- Restart fcitx5, and is these warning shown again?

If there is no error message (a log file like warning, named `rime.fcitx-rime.ERROR`), your issue is caused by usage instead of the nixpkgs package with high probability.

Could you check the lists?
- ibus is stopped when you use fcitx5
- Do you use `fcitx5-configtool` or other tools to config fcitx5 and add `Rime` into fcitx5
- Do you switch to Rime when trying input
- Do you try to use `F4` or `CTRL-grav` to switch rime schema? The both keys are the default keybindings. Anyway, it should popup a menu.

Edit:
Let me detail my case.
1. build nixos with fcitx5 (master branch) with librime in addons.
2. stop fcitx5 (`systemctl --user stop fcitx5-daemon`)
3. `rm -rf ~/.local/share/fcitx5` & `rm -rf ~/.config/fcitx5`
4. start fcitx5 (`fcitx5`, a new terminal and front ground.)
5. Use `fcitx5-configtool` to add rime.
5. popup notification: `Rime is under maintance ...` (Here, your **warning** will show in log files)
6. popup notification: `Rime is ready`
7. Switch to rime
8. `F4` can switch schema between `luna_pinyin` and `cangjie5`. And these schemas can work to input chinese.
9. Restart fcitx5 again.
10. Rime also work correctly and there is no warning.

During the whole process above, no error log is generated .
</del>
