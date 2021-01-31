From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Sun, 31 Jan 2021 15:19:53 +0000
Message-ID: <108672.c770398544@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-770398544
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try to help and also think it might be related to some issues with pam on nixos-unstable or related to flakes.
I think this because when I tried to increase the file descriptors limit with 
``` nix
security.pam.loginLimits = [
      {
        domain = "*";
        type = "soft";
        item = "nofile";
        value = "4096"; # four times the default; hopefully sufficient
      }
    ];
```
`ulimit -nS` still reports 1024.

But I am not sure what else could be done to bisect it (relatively new to nix).

EDIT: I am now sure that I probably face another issue disabling `security.hideProcessInformation = true;` gives me the option to login the wayland session.
