From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Tue, 21 Sep 2021 06:24:22 +0000
Message-ID: <136655.c923677707@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#issuecomment-923677707
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased against master (currently 69a9d335f633ef221327821089877c98004b70bc) in order to get the new cupy version (upgraded in https://github.com/NixOS/nixpkgs/commit/9c4a68a2519842d78543ef5cdb2ffb236d8a80e1). Unfortunately however I seem to have discovered a patchelf regression in the process. Without changing anything in the PR diff, on the latest master, I'm seeing a patchelf segfault that is reproducible:
```
...
patching /nix/store/030p8ynsjicyyiifajxkyzhmyrni7gnl-cudatoolkit-11.3.1/bin/ptxas...
find: '/nix/store/432xc7hrzjh6p49lh49axgk87zggpbsg-cudatoolkit-11.3.1-doc': No such file or directory
patching /nix/store/lvqc5baxznz5a5plhnjkv23rywl9q8nh-cudatoolkit-11.3.1-lib/lib/libcudart.so.11.3.109...
/nix/store/9jsp95c5r4pl1pdqzy9z405wj39czpwa-stdenv-linux/setup: line 100:  2286 Segmentation fault      (core dumped) patchelf --set-rpath "$rpath2" --force-rpath $i
builder for '/nix/store/6c5h63rd5lakmc43wfzc147806rysklp-cudatoolkit-11.3.1.drv' failed with exit code 139
```
Has anyone seen anything like this before?
