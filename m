From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Wed, 04 Aug 2021 19:40:23 +0000
Message-ID: <125979.rc682906430@nixpkgs.nixlore.dev>
In-Reply-To: <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r682906430
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -24,20 +24,11 @@ back into the test driver command line upon its completion. This allows
> [...]
> -The script `nixos-run-vms` starts the virtual machines defined by test.
> -
>  You can re-use the VM states coming from a previous run by setting the
>  `--keep-vm-state` flag.
>  
>  ```ShellSession
> -$ ./result/bin/nixos-run-vms --keep-vm-state
> +$ ./result/bin/nixos-test-driver --keep-vm-state

```suggestion
$ ./result/bin/nixos-test-driver --interactive --keep-vm-state
```
I don't think keeping the vm state on non interactive test is really useful.
