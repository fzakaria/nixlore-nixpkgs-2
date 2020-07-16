From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Thu, 16 Jul 2020 04:31:42 +0000
Message-ID: <91084.c659151764@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-659151764
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @adrian-gierakowski -- co-author of the change here. I'm a Mac guy, and I can't get linuxkit to work for me on Catalina, so I'm working on getting access to a Linux build machine for testing purposes.

Here's my take on what you're seeing: in the `buildImage` world, the image itself is assembled entirely inside the Linux builder. What you (quite reasonably) want in your use case is for the `streamLayeredImage` result script to run on the `darwin` host system, but for the store items which form the contents of the image to be built by the Linux builder. So I feel like something like this should work:
```nix
let
  linuxPkgs = import <nixpkgs> {  system = "x86_64-linux"; };
  hostPkgs = import <nixpkgs> {};
in
hostPkgs.dockerTools.streamLayeredImage {
  name = "hello";
  contents = [ linuxPkgs.hello ];
  config = {
    Cmd = [ "${linuxPkgs.hello}/bin/hello" ];
  };
}
```
