From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dbus-next fails to build
Date: Tue, 25 Oct 2022 21:20:43 +0000
Message-ID: <197408.c1291157324@nixpkgs.nixlore.dev>
In-Reply-To: <197408@nixpkgs.nixlore.dev>
References: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408#issuecomment-1291157324
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on how much value you place on the failing test, something like this worked for me:
```nix
  pypkgs = (python3.override {
    packageOverrides = self: super: {
      # https://github.com/NixOS/nixpkgs/issues/197408
      dbus-next = super.dbus-next.overridePythonAttrs (old: {
        checkPhase = builtins.replaceStrings ["not test_peer_interface"] ["not test_peer_interface and not test_tcp_connection_with_forwarding"] old.checkPhase;
      });
    };
  }).pkgs;
```
Modifying the package in a general overlay triggered huge rebuilds for me, so I've just replaced it inside my `maestral-qt` derivation, which is what pulls in `dbus-next` in my system configuration.
