From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraFlags in nixos containers can't handle values with spaces
Date: Tue, 01 Nov 2022 00:40:29 +0000
Message-ID: <198857.c1297859665@nixpkgs.nixlore.dev>
In-Reply-To: <198857@nixpkgs.nixlore.dev>
References: <198857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198857#issuecomment-1297859665
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like 

```
{ config, pkgs, lib, ... }:

{
  containers.test = {
    autoStart = true;
    ephemeral = true;

    privateNetwork = true;

    extraFlags = [
      "--system-call-filter='add_key keyctl bpf'"
    ];

    config = { config, pkgs, ... }: {
    };
  };
}
```
