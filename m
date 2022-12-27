From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-flashback crashes on login with nixos 22.11
Date: Tue, 27 Dec 2022 16:55:23 +0000
Message-ID: <207954.c1366042696@nixpkgs.nixlore.dev>
In-Reply-To: <207954@nixpkgs.nixlore.dev>
References: <207954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207954#issuecomment-1366042696
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean you tried adding the following to your configuration, tried logging into a Flashback session and then looked at the appropriate `coredumpctl` trace by `coredumctl gdb <pid>` and then entered `bt`?
```nix
  environment.systemPackages = with pkgs; [
    gdb
    # To link debug symbols to path where gdb can see them.
    glib
    gnome.gnome-flashback
  ];

  environment.enableDebugInfo = true;

  nixpkgs.overlays = [
    (final: prev: {
      # These three packages contain debug symbols since NixOS 22.11.
      # You do not need this overlay on that or later versions.
      gnome = prev.gnome.overrideScope' (gfinal: gprev: {
        gnome-flashback = gprev.gnome-flashback.overrideAttrs (attrs: {
          separateDebugInfo = true;
        });
      });
    })
  ];
}
```
What specificity does not work?
