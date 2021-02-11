From: "meatcar" <meatcar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.oci-containers: Systemd services fail silently, swallowing errors.
Date: Thu, 11 Feb 2021 19:52:36 +0000
Message-ID: <104750.c777748717@nixpkgs.nixlore.dev>
In-Reply-To: <104750@nixpkgs.nixlore.dev>
References: <104750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104750#issuecomment-777748717
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using the following module as a work around for now. It would need some tweaking for `podman`.

```nix
{ config, lib, ... }:
{
  systemd.services =
    lib.attrsets.mapAttrs'
      (name: _: {
        name = "docker-${name}";
        value = {
          serviceConfig = {
            StandardOutput = lib.mkForce "journal";
            StandardError = lib.mkForce "journal";
          };
        };
      })
      config.virtualisation.oci-containers.containers;
}
```

Source:
https://github.com/meatcar/deploy.denys.me/blob/f57031f1017bd98e032b2526f5694df1900bdf81/nixos/docker-fix.nix#L1-L16
