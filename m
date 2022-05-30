From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Avoid manual page conflicts with bcc
Date: Mon, 30 May 2022 05:04:07 +0000
Message-ID: <174654.rc884421712@nixpkgs.nixlore.dev>
In-Reply-To: <174654.rc884369391@nixpkgs.nixlore.dev>
References: <174654@nixpkgs.nixlore.dev> <174654.rc884369391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174654#discussion_r884421712
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -4,12 +4,20 @@
> [...]
>    pname = "bpftrace";
>    version = "0.14.1";
>  
> +  # Rename *.8 to *.bt.8 to avoid conflicts with original bcc programs
> +  # Cherry-picked from merged PR, remove this hook on next update
> +  # https://github.com/iovisor/bpftrace/pull/2242
> +  postUnpack = ''
> +    ${util-linux}/bin/rename .8 .bt.8 "$sourceRoot"/man/man8/*.8

The nativeBuildInputs variant also works when you cross-compile this packages, which is not the case when you prefixing it force-fully because `util-linux` is than for the host architecture rather than the build architecture.
