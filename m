From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doas-sudo-shim: init at 0.1.1
Date: Wed, 12 Apr 2023 14:20:25 +0000
Message-ID: <224487.rc1164210676@nixpkgs.nixlore.dev>
In-Reply-To: <224487.rc1161180152@nixpkgs.nixlore.dev>
References: <224487@nixpkgs.nixlore.dev> <224487.rc1161180152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224487#discussion_r1164210676
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas-sudo-shim/default.nix b/pkgs/tools/security/doas-sudo-shim/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +        --prefix PATH : ${lib.makeBinPath [ bash coreutils gawk glibc util-linux ]}
> +    '';
> +
> +  passthru.tests = {
> +    helpTest = runCommand "${pname}-helpTest" {} ''
> +      ${doas-sudo-shim}/bin/sudo -h > $out
> +      grep -q "Execute a command as another user using doas(1)" $out
> +    '';

Yes, plan is to do it in separate PR according to comments above.
> So one way I can do it is next. I can remove this test from this PR. Then make a new PR adding a NixOS submodule to `security.doas`, like `qemu` in `libvirtd`. Then add a NixOS module test, which I would link back to package via [20.7.5](https://nixos.org/manual/nixpkgs/stable/#ssec-nixos-tests-linking). Which should fit all the standing conventions as far as I know.
