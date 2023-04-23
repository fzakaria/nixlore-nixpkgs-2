From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-facebook: Add required configuration options
Date: Sun, 23 Apr 2023 11:43:36 +0000
Message-ID: <227772.c1519044636@nixpkgs.nixlore.dev>
In-Reply-To: <227772@nixpkgs.nixlore.dev>
References: <227772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227772#issuecomment-1519044636
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried
```nix
import ./make-test-python.nix ({ lib, ... }: {
  name = "mautrix-facebook";

  nodes.machine = { pkgs, ... }: {
    services.mautrix-facebook = {
      enable = true;
    };
  };

  testScript = ''
    machine.wait_for_unit("mautrix-facebook.service")
  '';
})
```
But the service does not fail when the configuration is invalid.
