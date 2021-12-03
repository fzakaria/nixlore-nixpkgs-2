From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.21.2 -> 3.22.1
Date: Fri, 03 Dec 2021 02:38:39 +0000
Message-ID: <147818.c985166961@nixpkgs.nixlore.dev>
In-Reply-To: <147818@nixpkgs.nixlore.dev>
References: <147818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147818#issuecomment-985166961
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch updated, ~~waiting on build to make sure I didn't screw anything up.~~

The patch is applied successfully, and I *think* CMake built, but then Clang and a bunch of other things were built, and then it finally errors with:

```
mkdir -p '/nix/store/7h02hky4nwn1i1hwnkfi0yf3f49r7igw-tzdata-2021c-bin/bin' \
                '/nix/store/7h02hky4nwn1i1hwnkfi0yf3f49r7igw-tzdata-2021c-bin/bin' '/nix/store/7h02hky4nwn1i1hwnkfi0yf3f49r7igw-tzdata-2021c-bin/bin' \
                '/nix/store/jpm9909yy84xzfgisnaps354sv2dpwjm-tzdata-2021c-dev/lib' \
                '/nix/store/i9cyrhrficgcbxqh8z63zz6qw0ryqdqk-tzdata-2021c-man/share/man/man3' '/nix/store/i9cyrhrficgcbxqh8z63zz6qw0ryqdqk-tzdata-2021c-man/share/man/man5' \
                '/nix/store/i9cyrhrficgcbxqh8z63zz6qw0ryqdqk-tzdata-2021c-man/share/man/man8'
checking stddef.h usability... yes
./zic-native -d '/nix/store/63h39m1dg50s4k91akzq9brqsygwhrcp-tzdata-2021c/share/zoneinfo'  -l GMT \
                `case '-' in ?*) echo '-p';; esac \
                ` - \
                -t '/private/tmp/nix-build-tzdata-2021c.drv-0/etc'
./zic-native: Can't link /nix/store/63h39m1dg50s4k91akzq9brqsygwhrcp-tzdata-2021c/share/zoneinfo/GMT to /nix/store/63h39m1dg50s4k91akzq9brqsygwhrcp-tzdata-2021c/share/zoneinfo//private/tmp/nix-build-tzdata-2021c.drv-0/etc: Operation not permitted
make: *** [Makefile:569: install] Error 1
error: builder for '/nix/store/iqqk2v0qs33ixqmpkj2va6w1yd59lkd4-tzdata-2021c.drv' failed with exit code 2;
```

I have absolutely no clue why this is happening (maybe sandbox?)

How exactly should I commit the updated patch? i.e. do I use the output of `git diff`, or `git format-patch` (as the original author did)? Only issue with the latter is that I guess I'd change the author info to the original author? Not sure.
