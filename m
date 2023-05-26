From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nar-serve: 0.4.0 -> 0.6.1
Date: Fri, 26 May 2023 01:40:04 +0000
Message-ID: <178851.c1563702699@nixpkgs.nixlore.dev>
In-Reply-To: <178851@nixpkgs.nixlore.dev>
References: <178851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178851#issuecomment-1563702699
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the [`nixos/tests/nar-serve.nix` test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/nix-serve.nix) was [broken](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.allDrivers.nar-serve.x86_64-linux) over a missing `import os` at the time this was merged, so you didn't get to see it turn red with this change.

With the missing `import os` [fixed](https://github.com/NixOS/nixpkgs/pull/234116):

Before this change:

```
$ nix-build nixos/tests/nar-serve.nix
...
server: must succeed: curl -o hello -f http://localhost:8383/nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh/bin/hello
server # [   35.479667] nar-serve[767]: 3 [cv79b81pjmva78whwwpr66l5mfj4pijh bin hello]
server # [   35.487353] nar-serve[767]: Fetching the narinfo: cv79b81pjmva78whwwpr66l5mfj4pijh.narinfo from: http://localhost/
server # [   35.502210] nar-serve[767]: narinfo StorePath: /nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh-hello-2.12
server # [   35.508395] nar-serve[767]: URL: nar/14dp7chhq8akhgyqvyfkdwgg4d696agd0zga80ib0f382qhc6p8c.nar.xz
server # [   35.515309] nar-serve[767]: Compression: xz
server # [   35.516918] nar-serve[767]: FileHash: sha256:14dp7chhq8akhgyqvyfkdwgg4d696agd0zga80ib0f382qhc6p8c
server # [   35.519784] nar-serve[767]: FileSize: 43624
server # [   35.522248] nar-serve[767]: NarHash: sha256:0wbkw4v6ykfmm0jjp61z28f9nsf8wzx2cb4mz4g0gnv64sj2vsdk
server # [   35.524580] nar-serve[767]: NarSize: 181368
server # [   35.526758] nar-serve[767]: References: cv79b81pjmva78whwwpr66l5mfj4pijh-hello-2.12 f3qlm2873bxlhxns4lrmrinvbzn933pj-glibc-2.34-210
server # [   35.530501] nar-serve[767]: fetching the NAR: nar/14dp7chhq8akhgyqvyfkdwgg4d696agd0zga80ib0f382qhc6p8c.nar.xz
server # [   35.535605] nar-serve[767]: newPath bin/hello
server # [   35.581548] nar-serve[767]: [negroni] 2023-05-26T00:34:36Z | 200 |       102.223886ms | localhost:8383 | GET /nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh/bin/hello
(finished: must succeed: curl -o hello -f http://localhost:8383/nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh/bin/hello, in 0.41 seconds)
```

After this change:

```
server: must succeed: curl -o hello -f http://localhost:8383/nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh/bin/hello
server # [   29.716220] nar-serve[776]: 3 [cv79b81pjmva78whwwpr66l5mfj4pijh bin hello]
server # [   29.722451] nar-serve[776]: Fetching the narinfo: cv79b81pjmva78whwwpr66l5mfj4pijh.narinfo from: http://localhost/
server # [   29.732232] nar-serve[776]: narinfo StorePath: /nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh-hello-2.12
server # [   29.736556] nar-serve[776]: URL: nar/14dp7chhq8akhgyqvyfkdwgg4d696agd0zga80ib0f382qhc6p8c.nar.xz
server # [   29.741487] nar-serve[776]: Compression: xz
server # [   29.743802] nar-serve[776]: FileHash: sha256:14dp7chhq8akhgyqvyfkdwgg4d696agd0zga80ib0f382qhc6p8c
server # [   29.748350] nar-serve[776]: FileSize: 43624
server # [   29.751017] nar-serve[776]: NarHash: sha256:0wbkw4v6ykfmm0jjp61z28f9nsf8wzx2cb4mz4g0gnv64sj2vsdk
server # [   29.754678] nar-serve[776]: NarSize: 181368
server # [   29.755824] nar-serve[776]: References: cv79b81pjmva78whwwpr66l5mfj4pijh-hello-2.12 f3qlm2873bxlhxns4lrmrinvbzn933pj-glibc-2.34-210
server # [   29.759341] nar-serve[776]: fetching the NAR: nar/14dp7chhq8akhgyqvyfkdwgg4d696agd0zga80ib0f382qhc6p8c.nar.xz
server # [   29.771493] nar-serve[776]: newPath bin/hello
server # [   29.778593] nar-serve[776]: [negroni] 2023-05-26T00:40:05Z | 404 |   63.002979ms | localhost:8383 | GET /nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh/bin/hello
server # curl: (22) The requested URL returned error: 404
...
Exception: command `curl -o hello -f http://localhost:8383/nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh/bin/hello` failed (exit code 22)
```

This test verifies nar-serve's ability to unpack the nar archive server-side and serve single files out of nar archives.

In [the new 0.6.1's `api/unpack/index.go`](https://github.com/numtide/nar-serve/blob/v0.6.1/api/unpack/index.go#L113), it looks like `hdr.Path` has /-prefixed names like `/bin/hello`, whereas in [the old 0.4.0's `api/unpack/index.go`](https://github.com/numtide/nar-serve/blob/v0.4.0/api/unpack/index.go#L107), `hdr.Name` names are not /-prefixed, like `bin/hello`.

We cannot work around this by fetching a path with an extra slash like `/nix/store/cv79b81pjmva78whwwpr66l5mfj4pijh//bin/hello` because this path is forwarded back to the canonical no-double-slashes path.

This seems like a regression in `nar-serve`.  I filed https://github.com/numtide/nar-serve/issues/23 about this.
