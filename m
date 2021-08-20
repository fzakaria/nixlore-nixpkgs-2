From: "pyle" <pyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host will inherit system from invocation and not target host (flake)
Date: Fri, 20 Aug 2021 22:03:05 +0000
Message-ID: <134952.c902980259@nixpkgs.nixlore.dev>
In-Reply-To: <134952@nixpkgs.nixlore.dev>
References: <134952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134952#issuecomment-902980259
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good point, but even so building with `--flake '.#targetHostNameThatIsAarch64'` still is still building the same package and produces the same error:
```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/b1kxbl7araqsqhfbd5m77vf41kiab6gh-append-initrd-secrets.drv', but I am a 'aarch64-linux' with features {benchmark, big-parallel, gccarch-armv8-a, kvm, nixos-test}
```

My flake at the moment has definitions for both architectures e.g.

```nix
flake-utils.lib.eachSystem [ "x86_64-linux" "aarch64-linux" ]  (
...
packages.nixosConfigurations = {
  r2 = nixpkgs.lib.nixosSystem {};
};
...
```

If i remove my x86 option, so the package only has aarch64 to build, I recieve the following:
```
error: flake 'git+file:///persist/pyle/.dotfiles' does not provide attribute 'packages.x86_64-linux.nixosConfigurations."r2".config.system.build.toplevel.drvPath', 'legacyPackages.x86_64-linux.nixosConfigurations."r2".config.system.build.toplevel.drvPath' or 'nixosConfigurations."r2".config.system.build.toplevel.drvPath'
```
