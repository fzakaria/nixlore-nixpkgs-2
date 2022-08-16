From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trivy: Missing dependencies
Date: Tue, 16 Aug 2022 15:57:25 +0000
Message-ID: <186952.c1216834187@nixpkgs.nixlore.dev>
In-Reply-To: <186952@nixpkgs.nixlore.dev>
References: <186952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186952#issuecomment-1216834187
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello

I can't find anything about this or any mention of the `docker-credential-desktop` binary in the trivy, trivy-db, or go-containerregistry source code or issue trackers

The only mention if `docker-credential-desktop` I can see is on stackoverflow

https://stackoverflow.com/questions/67642620/docker-credential-desktop-not-installed-or-not-available-in-path

to check if you have anything funky like the stackoverflow post: `< "${DOCKER_CONFIG:-$HOME/.docker}/config.json" jq '.credsStore,.credStore'`

my guess is there's a docker for darwin thing & some issue with your config

Another way to test if this is affects trivy specifically rather than the nixpkgs build would be to check if you have the same problem with the official trivy release
```sh
λ docker run -it nixos/nix
bash-5.1# nix run --extra-experimental-features "flakes nix-command" 'github:nixos/nixpkgs/nixos-unstable#trivy' image alpine:3.9
2022-08-16T15:47:50.346Z	INFO	Need to update DB
2022-08-16T15:47:50.346Z	INFO	DB Repository: ghcr.io/aquasecurity/trivy-db
2022-08-16T15:47:50.346Z	INFO	Downloading DB...
33.69 MiB / 33.69 MiB [-------------------------------------------------] 100.00% 5.00 MiB p/s 6.9s
2022-08-16T15:47:58.145Z	INFO	Vulnerability scanning is enabled
2022-08-16T15:47:58.145Z	INFO	Secret scanning is enabled
2022-08-16T15:47:58.145Z	INFO	If your scanning is slow, please try '--security-checks vuln' to disable secret scanning
2022-08-16T15:47:58.145Z	INFO	Please see also https://aquasecurity.github.io/trivy/v0.30.4/docs/secret/scanning/#recommendation for faster secret detection
# ...
```
works fine in a fresh container on linux, no dependencies pulled in from my global environment

on linux
```
λ nix-locate bin/docker-credential-desktop
# no results
```
I'm indexing darwin packages on my VM now but it's pretty slow
I'm 99% sure there's no package in nixpkgs that provides `docker-credential-desktop` so I couldn't add it to the wrapper even if it's key to using trivy on darwin
