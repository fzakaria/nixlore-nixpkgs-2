From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium: installed app won't launch
Date: Wed, 15 Dec 2021 10:40:05 +0000
Message-ID: <150826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150826
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I discovered today a really fun feature: installing web apps in chromium. For instance, if you browse to [https://xournal.online/](https://xournal.online/) on chromium, you can install the app locally:

![image](https://user-images.githubusercontent.com/2164118/146170216-3f1aeaad-e442-4adc-8864-2e2a0ffd947e.png)

Once installation is done, the website now runs as a separate application. You also should see on your desktop:

![image](https://user-images.githubusercontent.com/2164118/146170582-99454ceb-558b-4985-a7e5-2986a31a9a5f.png)

and in chrome://apps/ the app you installed. If you directly launch the app from chrome://apps/ it works directly. However, if you click on the app from the desktop, nothing happens. When inspecting the `.desktop file`, the reason is clear: it contains a line pointing to the unwrapped chromium:

```
Exec=/nix/store/76qscl06ahki1v240c9y76l4lixj45af-chromium-unwrapped-95.0.4638.54/libexec/chromium/chromium --profile-directory=Default --app-id=ncokflffjgpjncjjifkomecgbombmdgj
```

Instead, it should point to the wrapped chromium.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to https://xournal.online/
2. Install the app (button in url bar)
3. Launch it from the shortcut added in your desktop (at least appears in KDE plasma)

### How to fix it (edited)

I think the issue comes from this line in the wrapper script:

```
exec "/nix/store/76qscl06ahki1v240c9y76l4lixj45af-chromium-unwrapped-95.0.4638.54/libexec/chromium/chromium"   "$@"
```

To ensure the name of the executable is propagated properly, I guess it should instead be something like:

```
exec -a "$0" "/nix/store/76qscl06ahki1v240c9y76l4lixj45af-chromium-unwrapped-95.0.4638.54/libexec/chromium/chromium"   "$@"
```

### Notify maintainers

@primeos @danielfullmer @Frostman @thefloweringash

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150826
