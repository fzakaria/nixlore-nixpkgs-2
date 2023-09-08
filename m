From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: for cross compilers, don't build libgcc twice
Date: Fri, 08 Sep 2023 13:54:16 +0000
Message-ID: <249682.c1711712852@nixpkgs.nixlore.dev>
In-Reply-To: <249682@nixpkgs.nixlore.dev>
References: <249682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249682#issuecomment-1711712852
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before:
```sh
$ nix path-info -rsSh $(chase result) | LC_ALL=C sort -hk3
/nix/store/ryg2qa9qmzgv3gbj5x1s3ngj9an4dlir-libgcc-aarch64-unknown-linux-gnu-12.3.0                	535.6K	535.6K
/nix/store/20x7c06lpvkzzaz5gif7qv3slj8js13g-linux-headers-6.4                                      	  6.0M	  6.0M
/nix/store/zb4kxl0a6mmb456jb82c8250yk337hpp-glibc-aarch64-unknown-linux-gnu-2.37-8                 	 39.5M	 40.0M
/nix/store/15dk0vg596r9s4qnbhdrv8f17j85d6m1-glibc-aarch64-unknown-linux-gnu-2.37-8-bin             	  2.9M	 42.9M
/nix/store/ks5pfn0i1hhg0lyvg3vs9w4ss34074d2-ncurses-aarch64-unknown-linux-gnu-6.4                  	  3.9M	 43.9M
/nix/store/597n4rdf9pvkl0xwisf7vp85g4b7550n-glibc-aarch64-unknown-linux-gnu-2.37-8-dev             	  2.2M	 51.1M
/nix/store/z7hdlh9az0921i0lndb92kbm5yw1sssw-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0-libgcc	480.8K	 51.5M
/nix/store/c6a6p6z0gp1cfc8xpkijkklpslddy5dd-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0-lib   	  8.0M	 59.5M
/nix/store/1vspj5rw3anw190m753by8b9avja2hw3-gmp-with-cxx-aarch64-unknown-linux-gnu-6.3.0           	656.0K	 60.1M
/nix/store/cjzravcp3qwyzp0vw4lkc3axplys98al-spigot-aarch64-unknown-linux-gnu-20220606.eb585f8      	  1.2M	 65.2M
```

after:
```sh
$ nix path-info -rsSh $(chase result) | LC_ALL=C sort -hk3
/nix/store/ryg2qa9qmzgv3gbj5x1s3ngj9an4dlir-libgcc-aarch64-unknown-linux-gnu-12.3.0             	535.6K	535.6K
/nix/store/zb4kxl0a6mmb456jb82c8250yk337hpp-glibc-aarch64-unknown-linux-gnu-2.37-8              	 39.5M	 40.0M
/nix/store/prj327q5afj9xx9ghzg0kdq2qwxi25ng-ncurses-aarch64-unknown-linux-gnu-6.4               	  3.9M	 43.9M
/nix/store/0hs8ldbjxrbjihpfag054f6jpfr1jmq7-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0-lib	  8.1M	 48.1M
/nix/store/jfp807gjzxnfjffhpjgvfjaw127a13m9-gmp-with-cxx-aarch64-unknown-linux-gnu-6.3.0        	656.0K	 48.8M
/nix/store/w633g3prpnn25gi2nig064wfj176pwsx-spigot-aarch64-unknown-linux-gnu-20220606.eb585f8   	  1.2M	 53.9M
```

```
$ qemu-aarch64 ./result/bin/spigot "1+1"
2
```

works
