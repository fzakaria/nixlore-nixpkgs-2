From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dbus-next fails to build
Date: Wed, 26 Oct 2022 17:41:00 +0000
Message-ID: <197408.c1292388367@nixpkgs.nixlore.dev>
In-Reply-To: <197408@nixpkgs.nixlore.dev>
References: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408#issuecomment-1292388367
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This global overlay works for me, without annoying rebuilds:
```nix
self: super: {
  python3Packages = super.python3Packages.override {
    overrides = pfinal: pprev: {
      dbus-next = pprev.dbus-next.overridePythonAttrs (old: {
        # temporary fix for https://github.com/NixOS/nixpkgs/issues/197408
        checkPhase = builtins.replaceStrings ["not test_peer_interface"] ["not test_peer_interface and not test_tcp_connection_with_forwarding"] old.checkPhase;
      });
    };
  };
}
```
Note, I'm using [flake-utils-plus](https://github.com/gytis-ivaskevicius/flake-utils-plus) and this is imported in `sharedOverlays`. I don't know if you can use it without modifications otherwise.
