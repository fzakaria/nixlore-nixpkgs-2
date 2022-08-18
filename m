From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome-shell/rt-scheduler: Failed to set RT scheduler: Operation not permitted
Date: Thu, 18 Aug 2022 14:53:38 +0000
Message-ID: <187296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187296
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to enable `rt-scheduler` on NixOS 22.05.
I have `security.rtkit.enable = true;` and `"org/gnome/mutter" = { experimental-features = [ "scale-monitor-framebuffer" "rt-scheduler" ]; };` (in home-manager, checked using dconf).

In my logs, I can see that it's trying to enable it:
```
Aug 18 16:35:22 nixos-xps .gnome-shell-wr[4452]: Enabling experimental feature 'rt-scheduler'
```
but it fails:
```
Aug 18 16:35:22 nixos-xps .gnome-shell-wr[4452]: Failed to set RT scheduler: Operation not permitted
```

I can see that rtkit is working because I see some lines like that:
```
Aug 18 16:35:16 nixos-xps rtkit-daemon[3798]: Successfully made thread 3792 of process 3792 owned by 'gdm' high priority at nice level -11.
```

I also see many lines like this but I don't know if it's related:
```
Aug 18 16:35:17 nixos-xps .gnome-shell-wr[3365]: Failed to launch ibus-daemon: Failed to execute child process “ibus-daemon” (No such file or directory)
```

@jtojnar @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187296
