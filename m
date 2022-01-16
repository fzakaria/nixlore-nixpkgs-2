From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Sun, 16 Jan 2022 14:29:11 +0000
Message-ID: <154791.c1013886332@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1013886332
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The assertions seem to work correctly, but once I set the values (nixos test code) the service fails to start with:
>
> ```
> systemd[1]: Starting AdGuard Home: Network-level blocker...
> adguardhome-pre-start[2234]: Traceback (most recent call last):
> adguardhome-pre-start[2234]:   File "/nix/store/4d263m2v4clf88dpkig7d5nygp1pixsn-yaml-merge-unstable-2016-02-16/bin/.yaml-merge-wrapped", line 28, in <module>
> adguardhome-pre-start[2234]:     file1 = yaml.load(f)
> adguardhome-pre-start[2234]: TypeError: load() missing 1 required positional argument: 'Loader'
> systemd[1]: adguardhome.service: Control process exited, code=exited, status=1/FAILURE
> ```
>
> The config file already exists, since the service has ran before, without any settings

This error is related to an issue with yaml-merge (https://github.com/NixOS/nixpkgs/pull/155218)
Not anything to do with this module
Here is a workaround:
```
  nixpkgs.overlays = [ (self: super: {
    yaml-merge = super.yaml-merge.overrideAttrs (old: {
      src = super.fetchFromGitHub {
        owner = "abbradar";
        repo = "yaml-merge";
        rev = "2f0174fe92fc283dd38063a3a14f7fe71db4d9ec";
        sha256 = "sha256-S2eZw+FOZvOn0XupZDRNcolUPd4PhvU1ziu+kx2AwnY=";
      };
    });
  }) ];

```
