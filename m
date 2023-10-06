From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing fails to delete old folders
Date: Fri, 06 Oct 2023 09:34:13 +0000
Message-ID: <259256.c1750286031@nixpkgs.nixlore.dev>
In-Reply-To: <259256@nixpkgs.nixlore.dev>
References: <259256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259256#issuecomment-1750286031
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well it works in the webinterface. so it seems supported? also the default value for the id in our nixos module is the key, which also is the path. I usually do something like

```
settings.folders."/home/lass/sync".devices = [ "laptop" "desktop" ];
```

so all those ids are broken. as a workaround we could replace all / in the id, but that would break interaction with non nixos setups. PUTing the config seems to not have that issue. Were there any problems with PUTing the config if we want to override folders and devices anyway?
