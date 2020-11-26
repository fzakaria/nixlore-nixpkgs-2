From: "rvanlaar" <rvanlaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken librt.so.1 in Glibc
Date: Thu, 26 Nov 2020 16:53:33 +0000
Message-ID: <105051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105051
X-GitHub-Login: rvanlaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`ldd /nix/store/5didcr1sjp2rlx8abbzv92rgahsarqd9-glibc-2.32/lib/librt.so.1`
Results in:
```shell
/nix/store/5didcr1sjp2rlx8abbzv92rgahsarqd9-glibc-2.32/lib/librt.so.1: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/5didcr1sjp2rlx8abbzv92rgahsarqd9-glibc-2.32/lib/librt.so.1)
	linux-vdso.so.1 (0x00007ffe5c063000)
	libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007fbafadb8000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007fbafabc6000)
	/lib64/ld-linux-x86-64.so.2 (0x00007fbafae0a000)
```

The longer story is: 
I installed R and radian. Radian tries to load R and it breaks

**To Reproduce**
Steps to reproduce the behavior:
1. Install: nix-env -i R (I'm on unstable, upated today: 26th november 2020)
2. ldd /nix/store/5didcr1sjp2rlx8abbzv92rgahsarqd9-glibc-2.32/lib/librt.so.1
3. observe it not finding glibc

**Expected behavior**
Glibc to be resolvable.

**Additional context**
I installed R and radian: pip install --user radian
Running `radian` resulted in this crash. 

**Notify maintainers**
@edolstra  @Ma27 

**Metadata**

```shell
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/x9415lhm1rxr73l164frawp78jv8fqzb-nix-info
copying path '/nix/store/x9415lhm1rxr73l164frawp78jv8fqzb-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-54-generic, Ubuntu, 20.04.1 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(roland): `"nixpkgs-21.03pre253014.6625284c397, nixos-20.03-20.03.1619.ab3adfe1c76"`
 - nixpkgs: `/home/roland/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105051
