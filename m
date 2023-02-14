From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix-prefetch-docker: fix cross-platform use
Date: Tue, 14 Feb 2023 12:17:49 +0000
Message-ID: <216188.c1429657497@nixpkgs.nixlore.dev>
In-Reply-To: <216188@nixpkgs.nixlore.dev>
References: <216188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216188#issuecomment-1429657497
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to work for me, trying to add a regression test.

```shellSession
$ nix-build -A nix-prefetch-docker
$ ./result/bin/nix-prefetch-docker --json --os linux --arch arm64 --image-name pihole/pihole --image-tag 2023.02.01 >pkgs/build-support/docker/test/pihole-2023.02.01.json
FATA[0000] Error parsing image name "docker://pihole/pihole:2023.02.01": reading manifest 2023.02.01 in docker.io/pihole/pihole: manifest unknown 
```

EDIT: ofborg failed for unrelated reason.

@ofborg eval
