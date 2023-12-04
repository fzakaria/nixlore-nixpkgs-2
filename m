From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 04 Dec 2023 20:26:35 +0000
Message-ID: <256324.c1839420248@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1839420248
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > NOTE: I'm unable to move the code gating saxpy into a separate PR because its presence depends on final.cudaVersion and causes an infinite recursion error :(
> 
> It should work just fine on `master` I'm almost sure. I think the infinite recursion limitations have something to do with the present PR but I currently struggle to say more

Sorry I wasn't clear; I had tried to move the code to `master` but I ran into the infinite recursion error. I suspect it's because we can't have the presence of an attribute depend on the value of another one of the attributes in the package set?

Originally I had tried to do something to `./pkgs/development/compilers/cudatoolkit/extension.nix` like:

```nix
{
  inherit
    backendStdenv
    cudatoolkit
    cudaFlags
    markForCudatoolkitRootHook
    setupCudaHook;
} // final.lib.attrsets.optionalAttrs (final.lib.strings.versionAtLeast final.cudaVersion "11.4") {
  saxpy = final.callPackage ./saxpy { };
}
```

but that caused an infinite recursion error. Then I tried a different approach where I would filter out empty attribute sets:

```nix
final.lib.attrsets.filterAttrs (_: drv: drv != {}) {
  inherit
    backendStdenv
    cudatoolkit
    cudaFlags
    markForCudatoolkitRootHook
    setupCudaHook;
  
  saxpy = final.lib.attrsets.optionalAttrs (final.lib.strings.versionAtLeast final.cudaVersion "11.4") (
    final.callPackage ./saxpy { }
  );
}
```

but that *also* didn't work! At that point I gave up :(
