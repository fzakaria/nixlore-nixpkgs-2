From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Avoid manual page conflicts with bcc
Date: Mon, 30 May 2022 06:06:27 +0000
Message-ID: <174654.rc884447567@nixpkgs.nixlore.dev>
In-Reply-To: <174654.rc884369352@nixpkgs.nixlore.dev>
References: <174654@nixpkgs.nixlore.dev> <174654.rc884369352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174654#discussion_r884447567
X-GitHub-Login: martinetd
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

I've checked the patch applies, so yeah I guess it is better (the last release was quite old so was worried there'd be new man pages since but it doesn't look like there are)

Also note 0.15.0 got released a few days ago, but unfortunately it doesn't include this patch -- so the next update will not be removing this, but the one after it will.

(I'll update bpftrace to 0.15.0 this weekend unless someone beats me to it, from a quick look it should work without problem after removing `btf-dump-new-0.6.0.patch` that is no longer needed)
