From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvme: 1.1 -> 1.2
Date: Fri, 28 Oct 2022 22:34:54 +0000
Message-ID: <198348.c1295570576@nixpkgs.nixlore.dev>
In-Reply-To: <198348@nixpkgs.nixlore.dev>
References: <198348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198348#issuecomment-1295570576
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building
build flags: -j4
[1/41] Compiling C object nvme.p/nvme-models.c.o
[2/41] Compiling C object nvme.p/nvme-print.c.o
FAILED: nvme.p/nvme-print.c.o 
gcc -Invme.p -I. -I.. -Iccan -I../ccan -I/nix/store/wy83k1p2c6gx20bqiri5q61a3rfannzj-libnvme-1.2/include -I/nix/store/d88rv3cmik9b77wwbma6bihn70jcmsfb-util-linux-minimal-2.38.1-dev/include/uuid -I/nix/store/zki1ghfirw79w4b19ji68mvvlm0wsz6>
../nvme-print.c:3283:20: error: conflicting types for 'nvme_uuid_to_string'; have 'const char *(unsigned char *)'
 3283 | static const char *nvme_uuid_to_string(uuid_t uuid)
      |                    ^~~~~~~~~~~~~~~~~~~
In file included from /nix/store/wy83k1p2c6gx20bqiri5q61a3rfannzj-libnvme-1.2/include/nvme/tree.h:20,
                 from /nix/store/wy83k1p2c6gx20bqiri5q61a3rfannzj-libnvme-1.2/include/nvme/fabrics.h:14,
                 from /nix/store/wy83k1p2c6gx20bqiri5q61a3rfannzj-libnvme-1.2/include/libnvme.h:20,
                 from ../nvme-print.c:12:
/nix/store/wy83k1p2c6gx20bqiri5q61a3rfannzj-libnvme-1.2/include/nvme/util.h:605:5: note: previous declaration of 'nvme_uuid_to_string' with type 'int(unsigned char *, char *)'
  605 | int nvme_uuid_to_string(unsigned char uuid[NVME_UUID_LEN], char *str);
      |     ^~~~~~~~~~~~~~~~~~~
[3/41] Compiling C object nvme.p/nvme-rpmb.c.o
[4/41] Compiling C object nvme.p/fabrics.c.o
[5/41] Compiling C object nvme.p/nvme.c.o
ninja: build stopped: subcommand failed.
```

`nvme-cli` needs to be patched for this to work... turns out it is a bit difficult because the function signatures changed.

Maybe we should continue here once `nvme-cli` gets a new release as well...
