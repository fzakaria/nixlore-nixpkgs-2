From: "Panadestein" <Panadestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dbus-next fails to build
Date: Wed, 26 Oct 2022 14:03:13 +0000
Message-ID: <197408.c1292102552@nixpkgs.nixlore.dev>
In-Reply-To: <197408@nixpkgs.nixlore.dev>
References: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408#issuecomment-1292102552
X-GitHub-Login: Panadestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters How would you modify the package with a general overlay? Something like this didn't work for me:

```nix
(self: super: {
      python3 = super.python3.override {
         packageOverrides = pyself: pysuper: {
            dbus-next = pysuper.dbus-next.overridePythonAttrs (old: {
                checkPhase = builtins.replaceStrings ["not test_peer_interface"] ["not test_peer_interface and not test_tcp_connection_with_forwarding"] old.checkPhase;
            });
        };
     };
 })
```
