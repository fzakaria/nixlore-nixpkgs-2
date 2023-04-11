From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doas-sudo-shim: init at 0.1.1
Date: Tue, 11 Apr 2023 21:25:09 +0000
Message-ID: <224487.rc1163349842@nixpkgs.nixlore.dev>
In-Reply-To: <224487.rc1161180138@nixpkgs.nixlore.dev>
References: <224487@nixpkgs.nixlore.dev> <224487.rc1161180138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224487#discussion_r1163349842
X-GitHub-Login: SuperSandro2000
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

> So one way I can do it is next. I can remove this test from this PR. Then make a new PR adding a NixOS submodule to `security.doas`, like `qemu` in `libvirtd`. Then add a NixOS module test, which I would link back to package via [20.7.5](https://nixos.org/manual/nixpkgs/stable/#ssec-nixos-tests-linking). Which should fit all the standing conventions as far as I know.

That sounds like a good idea.
