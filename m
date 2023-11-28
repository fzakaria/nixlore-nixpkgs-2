From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Tue, 28 Nov 2023 17:34:32 +0000
Message-ID: <178717.c1830359957@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-1830359957
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but I think that at this point we'd benefit from introducing some tests. We could expose some in singularity's passthru so that ofborg knows to rerun them as things change.

I added the test case to `tests.trivial-builders.references` long ago, but didn't push until now because `tests.trivial-builders.references` had failed to build before I added the test case.

The commit containing the test case is now pushed.

Please also take a look at #204462

> And maybe a matter for a separate PR, but a NixOS integration test executing `singularity run` with an image assembled using `singularity-tools` would be nice.

Please take a look at #268199. Currently, I could only add image-running test for Apptainer because Sylabs SingularityCE (still) requires loop devices to mount the image to SESSIONDIR, which is not available in the Nix sandbox, no is it in `runInLinuxVM` build environment.
