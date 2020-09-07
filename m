From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing fails to start when using different user
Date: Mon, 07 Sep 2020 19:33:57 +0000
Message-ID: <97389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97389
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I want to use Syncthing with one user on a desktop system and configure it declaratively.

```
Sep 07 19:53:38 zipper systemd[1]: Started Syncthing service.
Sep 07 19:53:38 zipper syncthing[14277]: 19:53:38 WARNING: Failure on home directory: mkdir /var/lib/syncthing: permission denied
Sep 07 19:53:38 zipper systemd[1]: syncthing.service: Main process exited, code=exited, status=1/FAILURE
Sep 07 19:53:38 zipper systemd[1]: syncthing.service: Failed with result 'exit-code'.
Sep 07 19:53:38 zipper mgv2fq0jzd5x05hj50c6v78pb6idh4m0-merge-syncthing-config[14228]: curl: (7) Failed to connect to 127.0.0.1 port 8384: Connection refused
Sep 07 19:53:38 zipper systemd[1]: syncthing.service: Scheduled restart job, restart counter is at 5.
Sep 07 19:53:38 zipper systemd[1]: Stopped Syncthing service.
Sep 07 19:53:38 zipper systemd[1]: syncthing.service: Start request repeated too quickly.
Sep 07 19:53:38 zipper systemd[1]: syncthing.service: Failed with result 'exit-code'.
Sep 07 19:53:38 zipper systemd[1]: Failed to start Syncthing service.
Sep 07 19:53:39 zipper mgv2fq0jzd5x05hj50c6v78pb6idh4m0-merge-syncthing-config[14228]: curl: (7) Failed to connect to 127.0.0.1 port 8384: Connection refused
Sep 07 19:53:40 zipper mgv2fq0jzd5x05hj50c6v78pb6idh4m0-merge-syncthing-config[14228]: curl: (7) Failed to connect to 127.0.0.1 port 8384: Connection refused
Sep 07 19:53:41 zipper mgv2fq0jzd5x05hj50c6v78pb6idh4m0-merge-syncthing-config[14228]: curl: (7) Failed to connect to 127.0.0.1 port 8384: Connection refused
...
```

**To Reproduce**
Steps to reproduce the behavior:

```
  services.syncthing = {
    enable = true;
    user = "davidak";
    #dataDir = "/home/davidak/.syncthing";
    openDefaultPorts = true;
    declarative = {
      devices = { ... };
      folders = { ... };
    };
  };
```

Maybe it should be in the users home like in previous NixOS versions?

**Expected behavior**
syncthing working with my user

**Notify maintainers**
@jokogr 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2910.42674051d12 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2910.42674051d12, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: syncthing
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97389
