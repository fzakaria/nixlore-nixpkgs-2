From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable DEBUG_LIST
Date: Mon, 10 Jan 2022 00:01:54 +0000
Message-ID: <154181.c1008450757@nixpkgs.nixlore.dev>
In-Reply-To: <154181@nixpkgs.nixlore.dev>
References: <154181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154181#issuecomment-1008450757
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -E '(with import ./. {}; linkFarm "linux-configs" (lib.mapAttrsToList (n: v: { name = n; path = v.configfile; }) (lib.filterAttrs (n: v: (v.configfile or null) != null && !v.meta.unsupported) linuxKernel.kernels)))'
/nix/store/nk8xv2144virj0lpn7jbcdwhzydvvn9q-linux-configs
```

well, it builds everywhere™️
