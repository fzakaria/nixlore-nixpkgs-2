From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Tue, 12 Aug 2025 15:14:29 +0000
Message-ID: <250003.c3179786204@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3179786204
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For disabling timeout it's pretty similar as before but in this new, more idiomatic way:

```
{
  boot.initrd.systemd.settings.Manager = {
    DefaultDeviceTimeoutSec = "infinity";
  };
}
```

Although for overriding crypttab defaults it's this monstrosity:

```
{ config, lib, ... }:
{
  options.boot.initrd.luks.devices = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule (
        { name, ... }:
        {
          config = {
            crypttabExtraOpts = [ "tries=0" ];
          };
        }
      )
    );
  };
}
```

I still believe that the default `tries=3` option for unlocking encrypted disks is a bad joke and we should probably make an option to disable maximum amount of retries for a specific device.

Opinionated defaults are not allowed on nixpkgs therefore we have to make do with this :)
(although maybe retries CAN be allowed to be infinite by default to be matched with scripted initrd behavior, but it's planned to be phased out in the future)
