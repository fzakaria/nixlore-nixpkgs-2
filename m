From: "ozanvos" <ozanvos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build on Darwin
Date: Thu, 04 Mar 2021 15:35:21 +0000
Message-ID: <115083.c790705444@nixpkgs.nixlore.dev>
In-Reply-To: <115083@nixpkgs.nixlore.dev>
References: <115083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115083#issuecomment-790705444
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I confirmed that [nix-docker](https://github.com/LnL7/nix-docker#running-as-a-remote-builder) can do new builds with this:
```nix
{ localPkgs ? import <nixpkgs> {}
, imagePkgs ? import <nixpkgs> { system = "x86_64-linux"; }
}:

localPkgs.dockerTools.buildImage {
  name = "hello-docker";
  config = {
    Cmd = [ "${imagePkgs.hello.overrideAttrs (drv: { REBUILD = builtins.currentTime; })}/bin/hello" ];
  };
}
```
