From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.70 -> 0.9.72
Date: Tue, 14 Feb 2023 13:06:22 +0000
Message-ID: <211245.c1429719448@nixpkgs.nixlore.dev>
In-Reply-To: <211245@nixpkgs.nixlore.dev>
References: <211245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211245#issuecomment-1429719448
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rusty-snake Do you have a patch which we can apply? I tried the latest firejail master branch which is working for some wrappedBinaries but for example still fails for librewolf:
```
#! /nix/store/qqa28hmysc23yy081d178jfd9a1yk8aw-bash-5.2-p15/bin/bash -e
exec /run/wrappers/bin/firejail '--net=tornet' '--dns=46.182.19.48' '--ignore=private-dev' '--env=GTK_THEME=Adwaita:dark' '--env=MOZ_ENABLE_WAYLAND=1' '--dbus-user.talk=org.freedesktop.Notifications' '--profile=/nix/store/v0phcgd2bd8sjcnw5b0w2v3jl9w2p2gy-firejail-0.9.73/etc/firejail/librewolf.profile' -- /nix/store/sn35if55flrlx3rlp620r70pg9a0iq7n-librewolf-109.0.1-2/bin/librewolf "$@"
```
Results in
```
[...]
Cannot start application: No such file or directory
```

I also tried to revert a potential regression
``` 
substituteInPlace src/firejail/main.c \
  --replace 'int arg_shell_none = 1' 'int arg_shell_none = 0'
```
Still no luck :(
