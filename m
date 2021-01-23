From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Sat, 23 Jan 2021 00:35:59 +0000
Message-ID: <110473.c765800008@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-765800008
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update, looks like a hostnames with KDE issue. I think Gnome is fine. This is an upstream issue though, so I don't think there's anything we have to do (unless adding workaround for KDE)

```
nixos/unix:8  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos/unix:3  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos/unix:200  MIT-MAGIC-COOKIE-1 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 
nixos/unix:10  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos/unix:201  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos/unix:100  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos/unix:101  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos/unix:99  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos/unix:98  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos/unix:97  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
nixos-desktop/unix:0  MIT-MAGIC-COOKIE-1 yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy 
```

Adding the following entry as instructed above (inside the toolbox, but it's shared so it doesn't matter) makes everything work:
```
toolbox/unix:0  MIT-MAGIC-COOKIE-1  yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy
```

The other thing that works, is changing the hostname to nixos to match the keys with `hostname nixos` insider the container.

Filed this https://github.com/containers/toolbox/issues/679, unless anyone here has insight. I thought that toolbox was supposed to handle the Xauthority stuff as part of the entry script.

Note: This is not NixOS specific. There is an open issue with an ubuntu host having the same issue here: https://github.com/containers/toolbox/issues/197
