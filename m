From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPD fails to start
Date: Mon, 16 Jan 2023 17:39:49 +0000
Message-ID: <211103.c1384373974@nixpkgs.nixlore.dev>
In-Reply-To: <211103@nixpkgs.nixlore.dev>
References: <211103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211103#issuecomment-1384373974
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce it, there must be something else in your configuration. You can check [here](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.mpd.x86_64-linux) that the test (using the default configuration) is passing. An even simpler test is also passing:
```nix
import ./make-test-python.nix ({ pkgs, lib, ... }:
{
  name = "mpd";
  nodes.server = { ... }: { services.mpd.enable = true; };

  testScript = ''
    start_all()
    server.wait_for_unit("mpd.service")
  '';
})
```
