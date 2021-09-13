From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Mon, 13 Sep 2021 13:48:30 +0000
Message-ID: <136233.c918209581@nixpkgs.nixlore.dev>
In-Reply-To: <136233@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#issuecomment-918209581
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a test would be nice. Something like
```nix
  # A VM test of the NixOS module.
  vmTest =
    with import (nixpkgs + "/nixos/lib/testing-python.nix") { inherit system; };

    makeTest {
      nodes = {
        client = { ... }: {
          environment.systemPackages = [ curl ];
          services.owncast = {
            enable = true;
          };
        };
      };

      testScript =
        ''
          start_all()
          client.wait_for_unit("owncast.service")
          client.succeed("curl localhost:8080/api/status")
        '';
    };
```
