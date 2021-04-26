From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: add version check to passthru.tests
Date: Mon, 26 Apr 2021 08:49:43 +0000
Message-ID: <119636.c826642090@nixpkgs.nixlore.dev>
In-Reply-To: <119636@nixpkgs.nixlore.dev>
References: <119636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119636#issuecomment-826642090
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seem to be a problem with nixpkgs-review.

I checked out the pr and build it with nix-build.

```
[davidak@gaming:~/code/nixpkgs]$ gh pr checkout 119636
From github.com:NixOS/nixpkgs
 * [new ref]                 refs/pull/119636/head -> seaweedfs-add-install-check
Switched to branch 'seaweedfs-add-install-check'

[davidak@gaming:~/code/nixpkgs]$ nix-build -A seaweedfs.tests
these derivations will be built:
  /nix/store/j559rivz4dr3km6k8cfaj69mfc3pvvxp-weed-version.drv
these paths will be fetched (11.69 MiB download, 56.34 MiB unpacked):
  /nix/store/q7ggrlf02ycdn23d235589l59pll699q-seaweedfs-2.36
copying path '/nix/store/q7ggrlf02ycdn23d235589l59pll699q-seaweedfs-2.36' from 'https://cache.nixos.org'...
building '/nix/store/j559rivz4dr3km6k8cfaj69mfc3pvvxp-weed-version.drv'...
version 30GB 2.36  linux amd64
/nix/store/g4i2iwx9ray8mgfs77m7m37nmvviz01r-weed-version

[davidak@gaming:~/code/nixpkgs]$ ll /nix/store/g4i2iwx9ray8mgfs77m7m37nmvviz01r-weed-version
-r--r--r-- 1 root root 0 Jan  1  1970 /nix/store/g4i2iwx9ray8mgfs77m7m37nmvviz01r-weed-version
```

The result is an empty file in the nix store. Perfect.
