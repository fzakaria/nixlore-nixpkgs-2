From: "kpe" <kpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ecryptfs
Date: Sat, 13 May 2023 12:57:44 +0000
Message-ID: <231554.c1546646549@nixpkgs.nixlore.dev>
In-Reply-To: <231554@nixpkgs.nixlore.dev>
References: <231554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231554#issuecomment-1546646549
X-GitHub-Login: kpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were also other problems with `ecryptfs` like `ecryptfs-mount-private` not working because it cannot find a security wrapper file (which was not created; how should it have been created).
I ended up using this (not that I know what I'm doing), which allowed me mounting a private:
```nix
{ config, lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ecryptfs
    #ecryptfs-helper
  ];
  #security.pam.enableEcryptfs = true;
  #boot.supportedFilesystems = [ "ecryptfs" ];
  security.wrappers =
    let
      mkSetuidRoot = source:
        { setuid = true;
          owner = "root";
          group = "root";
          inherit source;
        };
    in
      {
        "mount.ecryptfs_private" = mkSetuidRoot "/run/current-system/sw/bin/mount.ecryptfs_private";
        "umount.ecryptfs_private" = mkSetuidRoot "/run/current-system/sw/bin/umount.ecryptfs_private";
      };
}
```
