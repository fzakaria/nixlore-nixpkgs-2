From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongosh package uses wrong node version v14.20.0 but needs >= 16.15.0
Date: Fri, 19 Aug 2022 03:23:03 +0000
Message-ID: <187337.c1220200976@nixpkgs.nixlore.dev>
In-Reply-To: <187337@nixpkgs.nixlore.dev>
References: <187337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187337#issuecomment-1220200976
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally there's no bin at the top level like there was for the old version:

```
$ ls /nix/store/x8blf1bzx6ya67hnwvpi37q349jns580-mongosh-1.5.0/
bin  lib
$ ls /nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/
lib
```

I think this is a node2nix regression as described in https://github.com/svanderburg/node2nix/issues/293.
