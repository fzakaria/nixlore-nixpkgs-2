From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: Input method integradion does not work
Date: Sat, 09 Dec 2023 21:19:12 +0000
Message-ID: <91925.c1848686561@nixpkgs.nixlore.dev>
In-Reply-To: <91925@nixpkgs.nixlore.dev>
References: <91925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91925#issuecomment-1848686561
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After getting some help from the great people here in #272670, I can confirm that it is caused by lacking the `NIX_PROFILES` environmental variable in the wrapping script inside tor-browser derivation on my machine.
You may also try the new derivation proposed in #260871 , which should be working fine, because it does not have the restrictive `env -i` in the wrapping script, which empty all the environmental variable and declare them later by the script.

Now I am just using the overlay shown below to add the `NIX_PROFILES` back in the current (23.11) tor-browser,  and `fcitx5` is working again, you may also try.
However, I have no idea whether it would cause some security / privacy issue or not, please use it at your owe risk.
```nix
final: prev:{
  tor-browser = prev.tor-browser.overrideAttrs(o: {
    buildPhase = builtins.replaceStrings [
    ''DBUS_SESSION_BUS_ADDRESS="\''${DBUS_SESSION_BUS_ADDRESS:-unix:path=\$XDG_RUNTIME_DIR/bus}" \\''
    ]
    [
    ''DBUS_SESSION_BUS_ADDRESS="\''${DBUS_SESSION_BUS_ADDRESS:-unix:path=\$XDG_RUNTIME_DIR/bus}" \\
    NIX_PROFILES="\''${NIX_PROFILES:-}" \\''
    ] o.buildPhase;
  });
}

```
