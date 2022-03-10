From: "keithy" <keithy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing is broken in stable
Date: Thu, 10 Mar 2022 10:10:20 +0000
Message-ID: <92271.c1063884101@nixpkgs.nixlore.dev>
In-Reply-To: <92271@nixpkgs.nixlore.dev>
References: <92271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92271#issuecomment-1063884101
X-GitHub-Login: keithy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible workaraound for the 700 issue above:
```
users.users.syncthing = {
    # Users/services in group syncthing, should be able to modify files being synced
    # However Home permissions are forced 700 for all users. 
    # This appears to be the workaround
    createHome = lib.mkForce false; 
```
If syncthing creates files with g+rw then users can simply join the syncthing group. Some special bits need setting g+s in the shared folders to keep things tidy.

```
  systemd.services.syncthing.serviceConfig = lib.mkIf config.services.syncthing.enable 
  {
  	  UMask = 0002;
  };
``` 
syncthing keeps permissions tight on the config file so rather than fight it, this script helps:
```
  environment.systemPackages = [ 
    (pkgs.writeScriptBin "syncthing_config" (''
      #! /usr/bin/env bash

      sudo -u syncthing nano '' 
      
      + config.services.syncthing.configDir + "/config.xml"))
  ];
```
