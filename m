From: "bamhm182" <bamhm182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add option to influence override strategies in systemd units
Date: Sat, 06 May 2023 07:42:24 +0000
Message-ID: <186314.c1537080347@nixpkgs.nixlore.dev>
In-Reply-To: <186314@nixpkgs.nixlore.dev>
References: <186314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186314#issuecomment-1537080347
X-GitHub-Login: bamhm182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having issues getting this to work, but it seems like it should be working if I am understanding it properly.

I have the following code within [this file](https://gitlab.com/bytepen/nixos/public/-/blob/wip-podman/src/common/services/podman.nix):
```
systemd.services = {
      ...
      "podman-compose@" = {
        enable = true;
        after = [ "podman-sys-prep.service" ];
        description = "Systemd service to manage podman-compose for %i";
        ...
        serviceConfig = {
          ...
          WorkingDirectory = "/etc/containers/compose/%i";
          ...
        };
      };
    };
```

and the following code within [this file](https://gitlab.com/bytepen/nixos/public/-/blob/wip-podman/src/common/containers/nextcloud/default.nix):
```
    systemd.services."podman-compose@nextcloud" = {
      wantedBy = [ "machines.target" ];
      overrideStrategy = "asDropinIfExists";
    };
```

However, that code doesn't link podman-compose@nextcloud.service to podman-compose@.service like I feel like this PR is stating it should. Instead, it creates a largely empty podman-compose@nextcloud.service which fails due to not having any of the required Exec lines. I have tried asDropin and asDropinIfExist, but neither work right for me. 

EDIT: It works exactly as show above. I had a failure to understand exactly what was happening as I've been using systemd templates differently (just symlink'ing to the template rather than creating a folder with an unlink'd override file). It was failing, and I was failing to read the error message, so I assumed that it was because it wasn't using the template. Thanks for your hard work!
