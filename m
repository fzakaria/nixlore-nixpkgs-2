From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: fix self-contradictory error messages
Date: Tue, 28 Mar 2023 23:28:59 +0000
Message-ID: <222852.c1487737717@nixpkgs.nixlore.dev>
In-Reply-To: <222852@nixpkgs.nixlore.dev>
References: <222852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222852#issuecomment-1487737717
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/223660

```
error: Package ‘systemd-253.1’ in /git/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:743 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-musl"
         package.meta.platforms = [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ]
         package.meta.badPlatforms = [ { isStatic = true; } ]
```
> Don't you think that the message is way to long now?

Only because people are using `lib.systems` string-lists.  Encouragement to stop doing that is a good thing :)

If you use patterns then you get nice concise printouts like `isStatic` that explain the author's intent, rather than a flattened pile of strings from which you must decipher "what do these platforms have in common?".
