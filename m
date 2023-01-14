From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-runner-docker: 1.8.2 -> 1.8.3
Date: Sat, 14 Jan 2023 01:20:44 +0000
Message-ID: <210599.c1382622294@nixpkgs.nixlore.dev>
In-Reply-To: <210599@nixpkgs.nixlore.dev>
References: <210599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210599#issuecomment-1382622294
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1.8.2 and v1.8.3 are literally the same binary:
```
❯ sha256sum /nix/store/cvvn8lmrrsg5w3089zq9c9hk5rv6wck6-drone-runner-docker-1.8.2/bin/drone-runner-docker
c8f944c7bec5ea689b11f9eae986067dbe8def3a4e443312f9abc05fd49912e7  /nix/store/cvvn8lmrrsg5w3089zq9c9hk5rv6wck6-drone-runner-docker-1.8.2/bin/drone-runner-docker
❯ sha256sum /nix/store/5zp3dns6afngv0qar4l4gncmsf4dg9sv-drone-runner-docker-1.8.3/bin/drone-runner-docker
c8f944c7bec5ea689b11f9eae986067dbe8def3a4e443312f9abc05fd49912e7  /nix/store/5zp3dns6afngv0qar4l4gncmsf4dg9sv-drone-runner-docker-1.8.3/bin/drone-runner-docker
```

Diff is https://github.com/drone-runners/drone-runner-docker/compare/v1.8.2...v1.8.3

They changed the Dockerfile and their CI/CD a bit, but nothing of interest nor that would require a change in nixpkgs.
Safe to merge.

The 22.11 backport for the previous version in #207889 is still open/unmerged.
Guess this replaces it :)
