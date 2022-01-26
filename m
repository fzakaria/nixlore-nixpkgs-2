From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 26 Jan 2022 13:33:57 +0000
Message-ID: <122420.c1022201942@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1022201942
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone is interested here are some performance comparisons (all done on QEMU on Silicon Mac).

TL;DR:

- SSHFS has the lowest latency and okay raw data throughput
- virtio has the best throughput for raw data writing by far
- rust-p9 is usable but slowest right now, latency for `find` is comparable with virtio so might be a 9P protocol limitation

I still think virtio 9p is the best all-purpose file system for containers on Mac, but sshfs should probably be kept as optional when lower latency is needed (and mutagen is not suitable).

### Setup

QEMU option:

```
-virtfs local,path=projects/oss/rust-9p,mount_tag=foo,id=foo,security_model=mapped-xattr
```

All 9p mounts have been done with:

```
# virtio
sudo mount -t 9p -o version=9p2000.L,trans=virtio,uname=$USER,msize=104857600,cache=mmap foo /mnt

# rust-9p
sudo mount -t 9p -o version=9p2000.L,trans=tcp,port=8564,uname=$USER,msize=104857600,cache=mmap 192.168.5.2 /mnt
```

and the target directory is the one of rust-9p.

### Benchmarks

9p-virtio:

```
colima:~$ sh /mnt/perf.sh 
+ cd /mnt/foo
+ time find target
real	0m 0.78s
user	0m 0.00s
sys	0m 0.10s
+ time cp -r target target3
real	0m 8.83s
user	0m 0.00s
sys	0m 1.10s
+ time rm -rf target3
real	0m 1.56s
user	0m 0.00s
sys	0m 0.30s
+ time dd 'if=/dev/zero' 'of=test.dat' 'bs=1G' 'count=3'
3+0 records in
3+0 records out
real	0m 1.72s
user	0m 0.00s
sys	0m 0.70s
```

SSHFS:

```
+ cd /mnt/foo
+ time find target
real	0m 0.45s
user	0m 0.04s
sys	0m 0.00s
+ time cp -r target target3
real	0m 5.28s
user	0m 0.03s
sys	0m 0.62s
+ time rm -rf target3
real	0m 0.74s
user	0m 0.00s
sys	0m 0.09s
+ time dd 'if=/dev/zero' 'of=test.dat' 'bs=1G' 'count=3'
3+0 records in
3+0 records out
real	0m 17.55s
user	0m 0.00s
sys	0m 2.26s
```

https://github.com/pfpacket/rust-9p via TCP transport:

```
colima:/$ sh /mnt/perf.sh 
+ cd /mnt/foo
+ time find target
real	0m 0.77s
user	0m 0.00s
sys	0m 0.11s
+ time cp -r target target3
real	0m 10.25s
user	0m 0.00s
sys	0m 1.45s
+ time rm -rf target3
real	0m 1.40s
user	0m 0.03s
sys	0m 0.17s
+ time dd 'if=/dev/zero' 'of=test.dat' 'bs=1G' 'count=3'
3+0 records in
3+0 records out
real	1m 8.48s
user	0m 0.00s
sys	0m 5.01s
colima:/$ 
```
