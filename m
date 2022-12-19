From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Mon, 19 Dec 2022 14:57:02 +0000
Message-ID: <167670.rc1052305425@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052305425
X-GitHub-Login: infinisil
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

I think the tests should be more extensive. This is a very generic function that can be applied to essentially any derivation. Does it work with `chromium`? What about Python packages or Haskell packages? Does it work with all derivations perhaps? Does it work with derivations that mess around with phases? Etc.
