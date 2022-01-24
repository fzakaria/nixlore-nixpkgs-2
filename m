From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: allow easier sharing between expression and driver script
Date: Mon, 24 Jan 2022 17:15:35 +0000
Message-ID: <156563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156563
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we use a lot of string interpolation to get information from the nix expression defining the test to the script running the driver. It would be nice to have a more principled way of doing this. My thought is to have a field in the driver that is written by Nix, converted to JSON, and then read by the driver script. 

A minimal example of how this would work:

```nix
import ./make-test-python.nix ({ ... } : {
  machine = { ... }: { };

  shared = {
    foo = 3;
  };

  testScript =
    ''
      assert shared.foo == 3
    '';
})
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156563
