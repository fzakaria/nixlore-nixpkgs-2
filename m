From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.3.5.0 -> 4.4.0.0
Date: Thu, 04 Mar 2021 06:21:45 +0000
Message-ID: <114776.c790329682@nixpkgs.nixlore.dev>
In-Reply-To: <114776@nixpkgs.nixlore.dev>
References: <114776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114776#issuecomment-790329682
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for the suggestions.

I addressed the nativeBuildInputs warnings. Regarding the stale-substitutes, I'd like to avoid checking of presence of `/bin/bash` before the substitution. In such case it's a noop AFAIK. What do you think?

I wanted to run the review with the  nixpkgs-review-checks extension myself, but ended up with:
```
# source ~/wsp/up/nixpkgs-review-checks/bashrc
# nixpkgs-review pr 114776
cached-nix-shell: updating cache
unpacking 'https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz'...
these paths will be fetched (14.29 MiB download, 61.12 MiB unpacked):
  /nix/store/0a66yh5sflnlnpvd528yld8j1y1am1si-libkrb5-1.18-dev
  /nix/store/0c9qxc8vyyglmjcxbv2gfx55pq7wc53y-bloaty-1.1
 ...
copying path '/nix/store/kjfl3bmyh4mgnikbzw8ryifx8zr0d97g-savepagenow-1.1.1' from 'https://cache.nixos.org'...
cached-nix-shell: "/tmp/nix-9361-1": expected "3896f10787f74542dec12486274a2a74", got "-"
cached-nix-shell: some files are already updated, cache won't be reused
cached-nix-shell: done in 22.611234472s
usage: /nix/store/f3x8n5jvj7qdby52psd6z4nrkgsdb4rw-nixpkgs-review-2.5.0/bin/nixpkgs-review [-h] {post-result,approve,comments,merge,pr,rev,wip} ...
/nix/store/f3x8n5jvj7qdby52psd6z4nrkgsdb4rw-nixpkgs-review-2.5.0/bin/nixpkgs-review: error: unrecognized arguments: --skip-package --skip-package digikam --skip-package envoy --skip-package iosevka --skip-package librealsense --skip-package libreoffice --skip-package lumo --skip-package pcl --skip-package mrtrix --skip-package simpleitk --skip-package smesh --skip-package tts --skip-package-regex .*ceph.* --skip-package-regex freecad --skip-package-regex opencascade.* --skip-package-regex .*pytorch.* --skip-package-regex .*sage.* --skip-package-regex samba4?Full --skip-package-regex .*tensorflow.* --skip-package-regex qgis.* --skip-package-regex .*vtk.* --skip-package-regex .*wine.* --skip-package-regex python\d+Packages\.baselines --skip-package-regex python\d+Packages\.edward --skip-package-regex python\d+Packages\.mask-rcnn --skip-package-regex python\d+Packages\.pyro-ppl --skip-package-regex python\d+Packages\.scikit-tda --skip-package-regex python\d+Packages\.torchgpipe --skip-package-regex python\d+Packages\.torchvision --skip-package-regex python\d+Packages\.tflearn --skip-package-regex python\d+Packages\.umap-learn 114776
```
