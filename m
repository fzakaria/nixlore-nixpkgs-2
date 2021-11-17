From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xmrig: FAILED TO APPLY MSR MOD, HASHRATE WILL BE LOW
Date: Wed, 17 Nov 2021 18:23:22 +0000
Message-ID: <146416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146416
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting up the xmrig service, It displays the message `FAILED TO APPLY MSR MOD, HASHRATE WILL BE LOW`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. 
```nix
services.xmrig = {
  enable = true;
  settings = {
    "autosave" = true;
    "cpu" = true;
    "opencl" = false;
    "cuda" = false;
    "pools" = [
      {
        "url" = "pool.supportxmr.com:443";
        # this wallet was created for this test
        "user" = "42NedUjDoofPSLsras4DChFVgVVonqXFo7iVau6DcxQDKWWSracWfB1XtEprm1PyKw1BXLSkPcHcvjcddVDWSZBD5ZKTiEg";
        "keepalive" = true;
        "tls" = true;
      }
    ];
  };
};
 ```
2. `journalctl -u xmrig.service`
3. See the output.

### Expected behavior
Not show this message.

### Additional context
I've tried the following:

1. Removing the `DynamicUser` attribute of the service;
2. Adding both `boot.kernelParams = [ "msr.allow_writes=on" ];` and `environment.systemPackages = [ pkgs.msr-tools ];`

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146416
