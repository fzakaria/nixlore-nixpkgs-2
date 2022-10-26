From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dbus-next fails to build
Date: Wed, 26 Oct 2022 19:00:24 +0000
Message-ID: <197408.c1292479650@nixpkgs.nixlore.dev>
In-Reply-To: <197408@nixpkgs.nixlore.dev>
References: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408#issuecomment-1292479650
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar setup, I have (minus the let bindings I have in my config):

```nix
nixpkgs.overlays = [
  (final: prev: {
    python3 = prev.python3.override {
      packageOverrides = self: super: {
        # https://github.com/NixOS/nixpkgs/issues/197408
        dbus-next = super.dbus-next.overridePythonAttrs (old: {
          checkPhase = builtins.replaceStrings ["not test_peer_interface"] ["not test_peer_interface and not test_tcp_connection_with_forwarding"] old.checkPhase;
        });
      };
    };
  })
   ...
];
```

@Panadestein So I don't see the difference between our configs...
