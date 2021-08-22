From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Sun, 22 Aug 2021 10:51:59 +0000
Message-ID: <131618.c903249570@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-903249570
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears like we have a couple of failures with the newer systemd version:

https://hydra.nixos.org/eval/1698173?filter=tests.systemd-&compare=1697597&full=

 - tests.systemd-confinement.{aarch64,x86_64}-linux: https://hydra.nixos.org/build/150447115 https://hydra.nixos.org/build/150446950
 - tests.systemd-journal.{aarch64,x86_64}-linux: https://hydra.nixos.org/build/150446897 https://hydra.nixos.org/build/150446721
  This seems to be due to our `dlopen` patching not properly working anymore:
  ```
  $ strace -e openat -- journalctl --grep foo
...
openat(AT_FDCWD, "/nix/store/g53fspaj03xks0zrknm4vbng04rcl5b1-acl-2.3.1/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pnw32sjmxaa2xjslync7gv3lyfppyd7x-kmod-27/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wkbsmc5knp24k7y9cxhxpbcgg35bn4dg-libcap-2.49-lib/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6dgsawl7pacs0am4cjnwb0v8c13j2k3i-libgcrypt-1.9.3/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7f4kkyb17fi2rphs1q2053885v809zp6-util-linux-2.36.2/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/i2hdyv1slrsgyygys8zjb4q0ydq2ycr2-linux-pam-1.5.1/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/79lh7p2jjwqimzwksnpaclc3zj42zqda-openssl-1.1.1k/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/m6b9770145k2djc0pvqb6rvrfz037d4g-lz4-1.9.3/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/3yikygrl534kvcdn8nrdywwjzzq5rj3q-xz-5.2.5/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/zxhhzd7x9iv9vd409h1mrr1acpc12k85-libseccomp-2.5.1-lib/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5n2n8n23578d0rkmn53k194yvhi3znd0-iptables-1.8.7/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libpcre2-8.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
  ```

 - tests.systemd-boot.aarch64-linux: https://hydra.nixos.org/build/150447165
 
There are a few more test failures that either look unrelated or are just some weird corner cases: https://hydra.nixos.org/eval/1698173?filter=&compare=1697597&full=1
