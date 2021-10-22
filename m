From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google compute engine fails to run google-startup-scripts.service
Date: Fri, 22 Oct 2021 15:56:38 +0000
Message-ID: <142581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142581
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With current nixpkgs, commit `34ad3ffe08adfca17fcb4e4a47bb5f3b113687be`, Google compute engine uses this systemd service to run startup scripts (metadata startup script and such):

https://github.com/NixOS/nixpkgs/blob/f442ae9fc1a1f5a08d503dcedd490823a034af19/nixos/modules/virtualisation/google-compute-config.nix#L154-L170

As you can see it expects `${gce}/bin/google_metadata_script_runner` to exist, which used to be the case, but for some reason, it's not there anymore:

```
$ ls /nix/store/y3nxrn3z6q6afqqhmrfdgwx2w56sqvj9-python3.9-google-compute-engine-20200113.0
lib  nix-support
```

The `bin/` subdirectory is not there.

This means, that `google-startup-scripts.service` is going to always fail now and whatever setup it performed is not performed anymore. Which means nothing works anymore.

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - nixpkgs: `/home/mark/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142581
