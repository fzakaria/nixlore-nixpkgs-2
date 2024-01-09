From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.oci-containers and running podman as user (rootless)
Date: Tue, 09 Jan 2024 09:54:35 +0000
Message-ID: <259770.c1882748989@nixpkgs.nixlore.dev>
In-Reply-To: <259770@nixpkgs.nixlore.dev>
References: <259770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259770#issuecomment-1882748989
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this today. Kinda disappointed as I used podman to run as a plain user. If anything, it would be nice to enhance the systemd logs, it's kinda hard to troubleshoot with the current output (or I missed sthg)
```
Jan 09 10:43:02 mcoudron systemd[1]: podman-ubuntu.service: Scheduled restart job, restart counter is at 4.
Jan 09 10:43:02 mcoudron systemd[1]: Starting podman-ubuntu.service...
Jan 09 10:43:02 mcoudron podman[633820]: 2024-01-09 10:43:02.172734648 +0100 CET m=+0.027625782 container create bf9d815115ac56fba8b700d442d48c7c4518207489baec0f11d2d3a90de07d1f (image=docker.io/library/ubuntu:latest, name=ubuntu, org.opencontainers.image>
Jan 09 10:43:02 mcoudron podman[633820]: 2024-01-09 10:43:02.163157694 +0100 CET m=+0.018048833 image pull c6b84b685f35f1a5d63661f5d4aa662ad9b7ee4f4b8c394c022f25023c907b65 ubuntu:latest
Jan 09 10:43:02 mcoudron podman[633820]: 2024-01-09 10:43:02.264354293 +0100 CET m=+0.119245426 container init bf9d815115ac56fba8b700d442d48c7c4518207489baec0f11d2d3a90de07d1f (image=docker.io/library/ubuntu:latest, name=ubuntu, PODMAN_SYSTEMD_UNIT=podman>
Jan 09 10:43:02 mcoudron podman[633820]: 2024-01-09 10:43:02.266034747 +0100 CET m=+0.120925885 container start bf9d815115ac56fba8b700d442d48c7c4518207489baec0f11d2d3a90de07d1f (image=docker.io/library/ubuntu:latest, name=ubuntu, PODMAN_SYSTEMD_UNIT=podma>
Jan 09 10:43:02 mcoudron systemd[1]: Started podman-ubuntu.service.
Jan 09 10:43:02 mcoudron podman-ubuntu-start[633820]: bf9d815115ac56fba8b700d442d48c7c4518207489baec0f11d2d3a90de07d1f
Jan 09 10:43:02 mcoudron podman[633916]: 2024-01-09 10:43:02.285604078 +0100 CET m=+0.016152156 container died bf9d815115ac56fba8b700d442d48c7c4518207489baec0f11d2d3a90de07d1f (image=docker.io/library/ubuntu:latest, name=ubuntu, org.opencontainers.image.r>
Jan 09 10:43:02 mcoudron podman[633916]: 2024-01-09 10:43:02.449397392 +0100 CET m=+0.179945469 container remove bf9d815115ac56fba8b700d442d48c7c4518207489baec0f11d2d3a90de07d1f (image=docker.io/library/ubuntu:latest, name=ubuntu, PODMAN_SYSTEMD_UNIT=podm>
Jan 09 10:43:02 mcoudron systemd[1]: podman-ubuntu.service: Deactivated successfully.
Jan 09 10:43:02 mcoudron systemd[1]: podman-ubuntu.service: Consumed 256ms CPU time, received 0B IP traffic, sent 76B IP traffic.
Jan 09 10:43:02 mcoudron systemd[1]: podman-ubuntu.service: Scheduled restart job, restart counter is at 5.
Jan 09 10:43:02 mcoudron systemd[1]: podman-ubuntu.service: Start request repeated too quickly.
Jan 09 10:43:02 mcoudron systemd[1]: podman-ubuntu.service: Failed with result 'start-limit-hit'.
```
