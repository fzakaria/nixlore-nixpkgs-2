From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 20 Dec 2022 10:01:34 +0000
Message-ID: <167670.rc1053131920@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc1052305425@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc1052305425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1053131920
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/incrementalBuild/default.nix b/pkgs/test/incrementalBuild/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      patch -p1 < ${./hello-removeFile.patch}
> +    '';
> +  });
> +
> +  incrementalBuiltHelloWithRemovedFile = buildIncremental.mkIncrementalBuild patchedHelloRemoveFile baseHelloRemoveFileArtifacts;
> +in
> +stdenv.mkDerivation {
> +  name = "patched-hello-returns-correct-output";

> I think the tests should be more extensive. This is a very generic function that can be applied to essentially any derivation. Does it work with `chromium`? What about Python packages or Haskell packages? Does it work with all derivations perhaps? Does it work with derivations that mess around with phases? Etc.

I understand, why more extensive tests are fine.

In terms of build time, larger tests, such as a Linux kernel build will increase the testing time massively.

I can introduce such tests as well, but i would argue that large tests that tests the same behavior like the small ones are not that beneficial.

In terms of python, or haskell, I have not the knowledge about the build systems that i can argue it works for them as well.
