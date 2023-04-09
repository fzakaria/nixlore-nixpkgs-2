From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doas-sudo-shim: init at 0.1.1
Date: Sun, 09 Apr 2023 09:21:55 +0000
Message-ID: <224487.rc1161253808@nixpkgs.nixlore.dev>
In-Reply-To: <224487.rc1161180138@nixpkgs.nixlore.dev>
References: <224487@nixpkgs.nixlore.dev> <224487.rc1161180138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224487#discussion_r1161253808
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas-sudo-shim/default.nix b/pkgs/tools/security/doas-sudo-shim/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  passthru.tests = {
> +    helpTest = runCommand "${pname}-helpTest" {} ''
> +      ${doas-sudo-shim}/bin/sudo -h > $out
> +      grep -q "Execute a command as another user using doas(1)" $out
> +    '';
> +
> +    nixosTestWhoami = testers.nixosTest {

This is a tricky one, I read through manuals, and this case doesn't fit much. If I understand correctly, NixOS test directory contains tests for NixOS modules, which here I am not testing. Rather, this is a package test, and I am using `testers.nixosTest` to test the package in an environment that it can run in (which NixOS vm is a great fit), rather than testing any NixOS modules. Since `doas` requires `suid`, I need some environment with working `doas`. It could be any other Linux in vm with `doas` and nix package manager, but NixOS is just much more convenient due to existing functions in `testers`. And according to [13.6](https://nixos.org/manual/nixpkgs/stable/#tester-nixosTest) it's primarily used externally, but not exclusively. Unfortunately, there aren't any precedents I could find in nixpkgs. And I don't want to break any standing conventions.

So one way I can do it is next. I can remove this test from this PR. Then make a new PR adding a NixOS submodule to `security.doas`, like `qemu` in `libvirtd`. Then add a NixOS module test, which I would link back to package via [20.7.5](https://nixos.org/manual/nixpkgs/stable/#ssec-nixos-tests-linking). Which should fit all the standing conventions as far as I know.

Please respond if you think that idea is viable. 

P.S. I am kind of new to nix, and just exploring functionalities.
