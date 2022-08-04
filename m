From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Thu, 04 Aug 2022 16:08:19 +0000
Message-ID: <181180.c1205459646@nixpkgs.nixlore.dev>
In-Reply-To: <181180@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#issuecomment-1205459646
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should remove Nix 2.9 since we decided that we shouldn't keep old versions around unless there is a compelling reason to do so.

i need nix 2.7 as workaround for https://github.com/NixOS/nix/issues/6572 (milestone: nix 2.11)

b2eea05b06baa2886039d61485d37c338ad3d578 removes nix 2.7. workaround:

```nix
# /etc/nixos/flake.nix
{
nix.package =
  let
    pkgs = import (builtins.fetchTarball {
        # nix 2.7 @ https://lazamar.co.uk/nix-versions/
        #url = "https://github.com/NixOS/nixpkgs/archive/bf972dc380f36a3bf83db052380e55f0eaa7dcb6.tar.gz";
        # 1 commit before b2eea05b06baa2886039d61485d37c338ad3d578 (nixVersions: remove 2.4 to 2.7)
        url = "https://github.com/NixOS/nixpkgs/archive/3faccf8814488deb8c4226455426c0fcac81ac7b.tar.gz";
    }) {};
  in
  pkgs.nixVersions.nix_2_7;
```
