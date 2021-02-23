From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anonymous NixOS modules (e.g. from flakes) cannot be disabled
Date: Tue, 23 Feb 2021 21:03:16 +0000
Message-ID: <114131.c784510956@nixpkgs.nixlore.dev>
In-Reply-To: <114131@nixpkgs.nixlore.dev>
References: <114131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114131#issuecomment-784510956
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that it's quite straightforward but I still think that it's better to rely on a test machine than to rebuild your own config.
```nix
import ./make-test-python.nix ({ pkgs, ... }: {
  name = "test";

  nodes.test = { pkgs, ... }: { disabledModules = [ {} ]; };

  testScript = ''
  '';
})
```
