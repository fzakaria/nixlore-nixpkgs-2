From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.kexec: better test if we are in a new system
Date: Sat, 16 Apr 2022 17:24:30 +0000
Message-ID: <168945.rc851652253@nixpkgs.nixlore.dev>
In-Reply-To: <168945.rc851651786@nixpkgs.nixlore.dev>
References: <168945@nixpkgs.nixlore.dev> <168945.rc851651786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168945#discussion_r851652253
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
> @@ -18,28 +16,32 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
>      node2.wait_for_unit("multi-user.target")
>      node2.shutdown()
> 
>      # Kexec node1 to the toplevel of node2 via the kexec-boot script
>      node1.succeed('touch /run/foo')
>      node1.execute('${nodes.node2.config.system.build.kexecBoot}/kexec-boot', check_return=False)
>      node1.succeed('! test -e /run/foo')
> +    node1.succeed('hello')

is that easier to read than `node.succeeds('[ "$(hostname)" = "node2" ])` ?
