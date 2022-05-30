From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Avoid manual page conflicts with bcc
Date: Mon, 30 May 2022 09:46:16 +0000
Message-ID: <174654.rc884638702@nixpkgs.nixlore.dev>
In-Reply-To: <174654.rc884369352@nixpkgs.nixlore.dev>
References: <174654@nixpkgs.nixlore.dev> <174654.rc884369352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174654#discussion_r884638702
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -4,12 +4,20 @@
> [...]
>    version = "0.14.1";
>  
> +  # Rename *.8 to *.bt.8 to avoid conflicts with original bcc programs
> +  # Cherry-picked from merged PR, remove this hook on next update
> +  # https://github.com/iovisor/bpftrace/pull/2242
> +  postUnpack = ''
> +    ${util-linux}/bin/rename .8 .bt.8 "$sourceRoot"/man/man8/*.8
> +  '';

`fetchpatch` can't cope with GitHub's summarised patch files containing "renamed this to that without content changes" rather than a full unified diff:

```
trying https://github.com/iovisor/bpftrace/commit/2df807dbae4037aa8bf0afc03f52fb3f6321c62a.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  9671  100  9671    0     0   5433      0  0:00:01  0:00:01 --:--:--  5433
error: Normalized patch '/build/patch' is empty (while the fetched file was not)!
Did you maybe fetch a HTML representation of a patch instead of a raw patch?

[ patch content omitted, see link above ]

note: keeping build directory '/tmp/nix-build-rename-manuals-to-avoid-conflicts-with-bcc.patch.drv-0'
error: builder for '/nix/store/ik47f913bwqcyxr6mknd9y1sdmx5c1mh-rename-manuals-to-avoid-conflicts-with-bcc.patch.drv' failed with exit code 1;
```
