From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 30 Sep 2021 11:49:11 +0000
Message-ID: <137069.c931249276@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#issuecomment-931249276
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at what's wrong with that broken `tensorflow-2.6.0-deps.tar.gz` file.
On the machine where I got it to build for `aarch64-linux` on the second try I found files with both the good and the bad hash in the store:

```
mschwaig@hydralisk /n/store > ls -alh | grep tensorflow-2.6.0-deps.tar.gz
-r--r--r--     1 root     root    184M Jan  1  1970 36jx274amppq7vndys5kw1r3qhvxnsy6-tensorflow-2.6.0-deps.tar.gz
-r--r--r--     2 root     root    193M Jan  1  1970 955jl5k0f9h1gah3hr2g4lzypi1wz62h-tensorflow-2.6.0-deps.tar.gz
mschwaig@hydralisk ~> nix hash file /nix/store/36jx274amppq7vndys5kw1r3qhvxnsy6-tensorflow-2.6.0-deps.tar.gz
sha256-PryC8pnWd4jf97dusb0rnPjcbXWiI4btXlJK4T6x2IM=
mschwaig@hydralisk ~ > nix hash file /nix/store/955jl5k0f9h1gah3hr2g4lzypi1wz62h-tensorflow-2.6.0-deps.tar.gz
sha256-uluy/WfgttsYqoUb+YhYMkMBOKblKeR643pcHWyxNwk=
```

I then compared the two files using `diffoscope`.

`mkl_dnn_v1` is missing in the archive that breaks the build. (Everything inside the `external/mkl_dnn_v1/` folder as well as the file `external/@mkl_dnn_v1.marker` file is missing in the broken one, otherwise the two archives' contents are identical.)

Looking up MKL it seems to be an Intel libarary, so I would guess Bazel configures it out for everything but x86_64 builds.

I also found a change (https://github.com/NixOS/nixpkgs/pull/126034) which made it so that `buildBazelPackage` would only fetch what's actually configured for the current build.

Maybe the `aarch64-linux` build only goes through if you build for `amd64-linux` first so that `buildBazelPackage` can pick up a file with the expected hash by chance. If that's the case I think we could disable `fetchConfigured` or configure different expected hashes for builds with and without MKL to fix the issue.
