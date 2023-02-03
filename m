From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kind.sigs.k8s.io do not work properly with rootless containers
Date: Fri, 03 Feb 2023 15:50:12 +0000
Message-ID: <214343.c1416054986@nixpkgs.nixlore.dev>
In-Reply-To: <214343@nixpkgs.nixlore.dev>
References: <214343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214343#issuecomment-1416054986
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've change my configuration to:
```
{
  environment.systemPackages = with pkgs; [
    kind
  ];

  virtualisation = {
    docker = {
      enable = true;
      storageDriver = "btrfs";
      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };
    podman = {
      enable = false;
      # Create a `docker` alias for podman, to use it as a drop-in replacement
      dockerCompat = true;
      # Required for containers under podman-compose to be able to talk to each other.
      defaultNetwork.dnsname.enable = true;
    };
  };
```

Same results:

```
$ podman
The program 'podman' is not in your PATH. It is provided by several packages.
You can make it available in an ephemeral shell by typing one of the following:
  nix-shell -p podman
  nix-shell -p podman-unwrapped

$ docker version
Client:
 Version:           20.10.21
 API version:       1.41
 Go version:        go1.19.4
 Git commit:        v20.10.21
 Built:             Thu Jan  1 00:00:00 1970
 OS/Arch:           linux/amd64
 Context:           default
 Experimental:      true

Server:
 Engine:
  Version:          20.10.21
  API version:      1.41 (minimum version 1.12)
  Go version:       go1.19.4
  Git commit:       v20.10.21
  Built:            Tue Jan  1 00:00:00 1980
  OS/Arch:          linux/amd64
  Experimental:     false
 containerd:
  Version:          v1.6.10
  GitCommit:        v1.6.10
 runc:
  Version:          1.1.4
  GitCommit:
 docker-init:
  Version:          0.19.0
  GitCommit:

$ echo $DOCKER_HOST
unix:///run/user/1000/docker.sock

$ kind create cluster
ERROR: failed to create cluster: running kind with rootless provider requires setting systemd property "Delegate=yes", see https://kind.sigs.k8s.io/docs/user/rootless/

$ sudo systemctl show user@service.conf | grep Delegate
Delegate=yes
DelegateControllers=memory pids

$
```

So the problem is not podman but the kind configuration.
