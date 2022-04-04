From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Mon, 04 Apr 2022 15:41:07 +0000
Message-ID: <166838.c1087716102@nixpkgs.nixlore.dev>
In-Reply-To: <166838@nixpkgs.nixlore.dev>
References: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838#issuecomment-1087716102
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce this here. Since all my machines are x86-64, I cannot use `--target-host` and instead tried cross compiling with `nix-build '<nixpkgs/nixos>' -A system -I nixos-config=i686.nix` where `i686.nix` has the following contents:
```
{ config, pkgs, ... }:

{
  boot.enableContainers = true;
  boot.isContainer = true;
  nixpkgs.crossSystem = {
    config = "i686-unknown-linux-gnu";
    system = "i686-linux";
  };   
}
```
However, this approach produces a `switch-to-configuration` file which references the correct (i686) perl.

I still assume that someone who is knowledgeable with the nixpkgs cross compilation architecture could resolve this very quickly, but time permitting I will also continue to think about this. @jkozak, do you have tuits to raise this issue over at our [Discourse](https://discourse.nixos.org/)?
