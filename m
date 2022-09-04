From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5+XMonad option missing in login manager
Date: Sun, 04 Sep 2022 20:47:28 +0000
Message-ID: <150741.c1236412711@nixpkgs.nixlore.dev>
In-Reply-To: <150741@nixpkgs.nixlore.dev>
References: <150741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150741#issuecomment-1236412711
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new version of KDE broke things again:

https://maxnatt.gitlab.io/posts/kde-plasma-with-i3wm/#kde-525-and-newer

Now if a user wants to use KDE + XMonad they have to run this command:

```sh
systemctl --user mask plasma-kwin_x11.service
```

And then create a new `plasma-xmonad.service` systemd service:

```ini
[Install]
WantedBy=plasma-workspace.target

[Unit]
Description=XMonad Window Manager
Before=plasma-workspace.target

[Service]
ExecStart=/nix/store/jy53q8lpwy5bfpxhvz2b8zmywnbyj62m-system-path/bin/xmonad
Slice=session.slice
Restart=on-failure
```

And lastly enable this service:

```
systemctl --user daemon-reload
systemctl --user enable plasma-xmonad.service
```

And the user has to manually update the `/nix/store/` path every time they update NixOS. This is really annoying and a super horrible user experience. It's incredibly hard for users to even figure out the above steps, this is not something users should have to deal with.

Can we please have NixOS automatically do the above steps when installing XMonad, just like how it used to in the past, so that way XMonad *just works* without requiring any extra steps from the user?
