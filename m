From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 12:13:03 +0000
Message-ID: <242135.rc1257471785@nixpkgs.nixlore.dev>
In-Reply-To: <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257471785
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -789,8 +875,16 @@ def copy_from_host_via_shell(self, source: str, target: str) -> None:
> [...]
> -        among all the VMs (using a temporary directory).
> +        """
> +        Copies a file from host to machine, e.g.,
> +        `copy_from_host("myfile", "/etc/my/important/file")`.
> +
> +        The first argument is the file on the host. The file needs to be
> +        accessible while building the nix derivation. The second argument is
> +        the location of the file on the machine.

```suggestion
        The first argument is the file on the host. Note that the "host" refers
        to the environment in which the test driver runs, which is typically the
        Nix build sandbox.
        
        The second argument is the location of the file on the machine that will be written to.
```
