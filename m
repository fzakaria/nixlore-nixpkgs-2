From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyscall: init at 0.0.3
Date: Mon, 22 Nov 2021 14:49:07 +0000
Message-ID: <145809.rc754348523@nixpkgs.nixlore.dev>
In-Reply-To: <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev> <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809#discussion_r754348523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsyscall/default.nix b/pkgs/development/python-modules/rsyscall/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  # nix: can't use Nix in the build sandbox
> +  # pgid: /proc/sys/kernel/ns_last_pid doesn't exist
> +  # fuse: /dev/fuse doesn't exist
> +  checkPhase = ''
> +  # we want to test against the actual installed version
> +  cd $out
> +  pytest -k 'not test_ssh and not test_net and not test_nix and not test_pgid and not test_fuse'
> +  '';

```suggestion
  checkPhase = ''
    # we want to test against the actual installed version
    cd $out
    pytest -k 'not test_ssh and not test_net and not test_nix and not test_pgid and not test_fuse'
  '';
```
