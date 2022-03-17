From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Thu, 17 Mar 2022 22:18:33 +0000
Message-ID: <164016.c1071634087@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#issuecomment-1071634087
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I couldn't make the build-result unchanged, because the order of `upstreamSystemUnits` and `upstreamUserUnits` changed (due to merging the lists). The order of those lists shouldn't affect functionality.

I ran for each of the commits to make sure they succeed:

```
nix-build nixos/release.nix -A tests.systemd.x86_64-linux
```
