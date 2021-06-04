From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Fri, 04 Jun 2021 20:38:58 +0000
Message-ID: <125600.c854986044@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-854986044
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```{ config, pkgs, lib, ... }:
{
  config = lib.mkIf config.virtualisation.anbox.enable {
    boot.kernelPatches = [
      {
        name = "ashmem-binder";
        patch = null;
        extraConfig = ''
          ASHMEM y
          ANDROID y
          ANDROID_BINDER_IPC y
          ANDROID_BINDERFS y
          ANDROID_BINDER_DEVICES binder,hwbinder,vndbinder
        '';
      }
    ];
  };
}
```
I patched my nixpkgs with this PR, My kernel version is 5.11.21, and the above code snippet is what I have imported as a module to enable the kernel configs

EDIT: The audio issue would be resolved with this PR for anbox https://github.com/anbox/anbox/pull/1034 but it has yet to be merged and I don't know if it ever will
