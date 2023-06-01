From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Thu, 01 Jun 2023 15:42:09 +0000
Message-ID: <235036.c1572295403@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1572295403
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the module update, so that leaves the optix support potentially broken.

If this does break optix it can be fixed with the following configuration while we figure out a better solution:
```nix
systemd.tmpfiles.rules = [
  "L+ /usr/share/nvidia - - - - ${pkgs.addOpenGLRunpath.driverLink}/share/nvidia"
];
```

It should be good to merge now.
