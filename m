From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyscall: init at 0.0.3
Date: Tue, 06 Sep 2022 15:20:59 +0000
Message-ID: <145809.rc963843597@nixpkgs.nixlore.dev>
In-Reply-To: <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev> <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809#discussion_r963843597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsyscall/default.nix b/pkgs/development/python-modules/rsyscall/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "net"    # /dev/net/tun doesn't exist
> +    "nix"    # can't use Nix in the build sandbox
> +    "pgid"   # /proc/sys/kernel/ns_last_pid doesn't exist
> +    "fuse"   # /dev/fuse doesn't exist
> +  ];
> +  # pytestCheckHook runs against the source tree rather than the installed version by default,
> +  # but we need to test against the installed version because there's a compiled extension.
> +  preCheck = "cd $out";

```suggestion
  preCheck = ''
    # pytestCheckHook runs against the source tree rather than the installed version by default,
    # but we need to test against the installed version because there's a compiled extension.
    cd $out
  '';
```
