From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Fri, 19 Jun 2020 19:56:59 +0000
Message-ID: <91046.rc443020339@nixpkgs.nixlore.dev>
In-Reply-To: <91046.patch.7e7aa529d949@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev> <91046.patch.7e7aa529d949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#discussion_r443020339
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.xml b/nixos/doc/manual/development/running-nixos-tests-interactively.xml
> @@ -38,7 +38,11 @@ starting VDE switch for network 1
> [...]
> -  The machine state is kept across VM restarts in
> -  <filename>/tmp/vm-state-</filename><varname>machinename</varname>.
> +  You can keep the VMs states by using the <command>--keep-vm-state</command> flag.
> +<screen>
> +<prompt>$ </prompt>./result/bin/nixos-run-vms --keep-vm-state
> +</screen>
> +  The machine state will then be stored in the
> +  <filename>/tmp/vm-state-</filename><varname>machinename</varname> directory.

`/tmp` may be misleading, `$TMPDIR` may be clearer.
