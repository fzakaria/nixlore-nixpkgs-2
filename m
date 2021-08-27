From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Fri, 27 Aug 2021 10:43:01 +0000
Message-ID: <135877.c907109266@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-907109266
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libguestfs` fails to build on:

```
make[3]: Entering directory '/build/libguestfs-1.40.2/test-data/blank-disks'
qemu-img create -f raw blank-disk-1s.raw 512
qemu-img create -f qcow2 -o preallocation=metadata blank-disk-1s.qcow2 512
qemu-img create -f raw blank-disk-1K.raw 1K
qemu-img create -f qcow2 -o preallocation=metadata blank-disk-1K.qcow2 1K
qemu-img create -f raw blank-disk-1M.raw 1M
qemu-img create -f qcow2 -o preallocation=metadata blank-disk-1M.qcow2 1M
Formatting 'blank-disk-1s.raw', fmt=raw size=512
Formatting 'blank-disk-1s.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off preallocation=metadata compression_type=zlib size=512 lazy_refcounts=off refcount_bits=16
Formatting 'blank-disk-1K.raw', fmt=raw size=1024
Formatting 'blank-disk-1K.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off preallocation=metadata compression_type=zlib size=1024 lazy_refcounts=off refcount_bits=16
Formatting 'blank-disk-1M.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off preallocation=metadata compression_type=zlib size=1048576 lazy_refcounts=off refcount_bits=16
Formatting 'blank-disk-1M.raw', fmt=raw size=1048576
qemu-img create -f qcow2 -b blank-disk-1M.raw blank-disk-with-backing.qcow2
qemu-img: blank-disk-with-backing.qcow2: Backing file specified without backing format
Detected format of raw.make[3]: *** [Makefile:1894: blank-disk-with-backing.qcow2] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/libguestfs-1.40.2/test-data/blank-disks'
make[2]: *** [Makefile:1774: all-recursive] Error 1
make[2]: Leaving directory '/build/libguestfs-1.40.2/test-data'
make[1]: *** [Makefile:1971: all-recursive] Error 1
make[1]: Leaving directory '/build/libguestfs-1.40.2'
make: *** [Makefile:1874: all] Error 2
builder for '/nix/store/522y18r29bisgj7h17ywiyh5y56awqg1-libguestfs-1.40.2.drv' failed with exit code 2
```

It seems like this is due to missing parameter `-F raw` at https://github.com/libguestfs/libguestfs/blob/v1.40.2/test-data/blank-disks/Makefile.am#L53. This has been fixed in libguestfs 1.42.0.
