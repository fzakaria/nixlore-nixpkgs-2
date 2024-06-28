From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to ensure container volume is mounted
Date: Fri, 28 Jun 2024 10:16:39 +0000
Message-ID: <136432.c2196575644@nixpkgs.nixlore.dev>
In-Reply-To: <136432@nixpkgs.nixlore.dev>
References: <136432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136432#issuecomment-2196575644
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently hitting this problem as well.
For example my `traefik` service has the following problem:
```nix
    virtualisation.oci-containers.containers.traefik = {
      image = "docker.io/traefik:latest";
      ports = [
        "80:80"
        "8080:8080"
      ];
      cmd = [
        "--api.insecure=true"
        "--providers.docker"
        "--log.level=debug"
      ];
      volumes = [
        "/run/user/1000/podman/podman.sock:/var/run/docker.sock"
      ];
    };
```
it needs to bind my `podman.sock` file but currently, if I bootup my server, `traefik` startsup faster than the `podman.socket` file which results into a failed start for `traefik` and I have to manually restart the service again.
