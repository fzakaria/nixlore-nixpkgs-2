From: "brandonweeks" <brandonweeks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable FORTIFY_SOURCE
Date: Tue, 11 Jan 2022 20:23:58 +0000
Message-ID: <154370.c1010331396@nixpkgs.nixlore.dev>
In-Reply-To: <154370@nixpkgs.nixlore.dev>
References: <154370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154370#issuecomment-1010331396
X-GitHub-Login: brandonweeks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -E '(with import ./. {}; linkFarm "linux-configs" (lib.mapAttrsToList (n: v: { name = n; path = v.configfile; }) (lib.filterAttrs (n: v: (v.configfile or null) != null && !v.meta.unsupported) linuxKernel.kernels)))'
/nix/store/qdczas9ic14720s6hydbmq0jy25ygpi3-linux-configs
```
