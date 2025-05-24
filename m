From: "otopetrik" <otopetrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitlab-runner`s are broken using podman's docker socket
Date: Sat, 24 May 2025 21:23:32 +0000
Message-ID: <151108.c2907056090@nixpkgs.nixlore.dev>
In-Reply-To: <151108@nixpkgs.nixlore.dev>
References: <151108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151108#issuecomment-2907056090
X-GitHub-Login: otopetrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another possibility to solve this would be to change the `podman` module to make the socket accessible to the `docker` group if `dockerSocket.enable = true;`.

There seems to be mismatch between `podman.dockerSocket.enable` (creates `/run/docker.sock`) and gitlab-runner (expects `/var/run/docker.sock`). 

Gitlab-runner version 17.11.0, nixos 25.05.
```
ERROR: Failed to remove network for build
ERROR: Preparation failed: Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running? (docker.go:1041:0s)
```

Not idea which is path is correct.

Adding another symlink makes it work:
```
systemd.sockets.podman.socketConfig.Symlinks = [
    "/var/run/docker.sock"
  ];
```

(`podman.dockerSocket.enable = true` is still needed, without it gitlab-runner module does not place the user in the `podman` group)
