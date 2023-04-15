From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 1.0.0 -> 1.1.0
Date: Sat, 15 Apr 2023 12:29:12 +0000
Message-ID: <226265.c1509763413@nixpkgs.nixlore.dev>
In-Reply-To: <226265@nixpkgs.nixlore.dev>
References: <226265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226265#issuecomment-1509763413
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested a full system cross compile:

```nix
with import ./. { crossSystem = "aarch64-linux"; };
(nixos {
  fileSystems."/" = {
    device = "/dev/sda";
  };

  # GRUB has never cross compiled
  boot.loader.systemd-boot.enable = true;
}).toplevel
```

And a fairly complex static build, `pkgsStatic.connmanMinimal`.
