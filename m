From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Tue, 20 Dec 2022 14:14:16 +0000
Message-ID: <162562.c1359427407@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1359427407
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using xorg & SDDM, and I _do_ seem to have to `sudo chown shados /tmp/.X11-unix` for gamescope launched from within Steam to work. But, that directory *is* owned by root on my system, so why doesn't it work? Quick check of what things look like within steam's FHS env namespace reveals the issue:
```
shados@dreamlogic[~] λ ls -lah /tmp/.X11-unix
total 42K
drwxrwxrwt  2 root root  3 Dec 21 00:25 .
drwxrwxrwt 18 root root 30 Dec 21 00:30 ..
srwxrwxrwx  1 root root  0 Dec 20 22:45 X0
shados@dreamlogic[~] λ steam-run ls -lah /tmp/.X11-unix
total 42K
drwxrwxrwt  2 nobody nogroup  3 Dec 21 00:25 .
drwxrwxrwt 18 nobody nogroup 30 Dec 21 00:30 ..
srwxrwxrwx  1 nobody nogroup  0 Dec 20 22:45 X0
shados@dreamlogic[~] λ sudo chown shados /tmp/.X11-unix
[sudo] password for shados:
shados@dreamlogic[~] λ steam-run ls -lah /tmp/.X11-unix
total 42K
drwxrwxrwt  2 shados nogroup  3 Dec 21 00:25 .
drwxrwxrwt 18 nobody nogroup 30 Dec 21 00:30 ..
srwxrwxrwx  1 nobody nogroup  0 Dec 20 22:45 X0
```

It appears that Steam's namespace maps all instances of users *other* than the current one in to `nobody`, and this causes the issue. This is also why it works fine for me if I use it outside of Steam. This behaviour is coming from bubblewrap, which `buildFHSUserEnv` uses under the hood, but I'm not sure how to fix this. I believe Flatpak also uses bubblewrap for sandboxing, so if this is working with Flatpak Steam, it may be worth taking a look at what it's doing...
