From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5+XMonad option missing in login manager
Date: Sun, 04 Sep 2022 21:46:14 +0000
Message-ID: <150741.c1236420750@nixpkgs.nixlore.dev>
In-Reply-To: <150741@nixpkgs.nixlore.dev>
References: <150741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150741#issuecomment-1236420750
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get XMonad to work by adding this to my NixOS config:

```
systemd.user.services = {
  plasma-kwin_x11 = {
    enable = false;
  };

  plasma-xmonad = {
    wantedBy = ["plasma-workspace.target"];
    description = "XMonad Window Manager";
    before = ["plasma-workspace.target"];
    serviceConfig = {
      ExecStart = "/nix/store/jy53q8lpwy5bfpxhvz2b8zmywnbyj62m-system-path/bin/xmonad";
      Slice = "session.slice";
      Restart = "on-failure";
    };
  };
};
```

But I still have to hard-code the `/nix/store/` path, because I don't have access to the xmonad derivative.

So this really should be done automatically by the xmonad package.
