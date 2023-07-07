From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 17:11:04 +0000
Message-ID: <239389.c1625704787@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1625704787
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, Wayland works as well using the following configuration:
```
services.xserver.displayManager.sddm = {
  enable = true;
  settings = {
    General = {
      DisplayServer = "wayland";
      InputMethod = "";
    };
    Wayland.CompositorCommand = "${pkgs.weston}/bin/weston --shell=fullscreen-shell.so";
  };
};
```

The greeter is stable and even feels a bit less glitchy than x11-user, but the keyboard layout is US English.
