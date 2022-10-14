From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: strip path to the binary from prints
Date: Fri, 14 Oct 2022 10:20:49 +0000
Message-ID: <195934.rc995599778@nixpkgs.nixlore.dev>
In-Reply-To: <195934.rc995494236@nixpkgs.nixlore.dev>
References: <195934@nixpkgs.nixlore.dev> <195934.rc995494236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195934#discussion_r995599778
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftools/strip-binary-name.patch b/pkgs/os-specific/linux/bpftools/strip-binary-name.patch
> @@ -0,0 +1,15 @@
> [...]
> +I see no sense in including the full path in outputs like bpftool --version
> +Especially as argv[0] may not include it, based on calling via $PATH or not.
> +--- a/tools/bpf/bpftool/main.c
> ++++ b/tools/bpf/bpftool/main.c
> +@@ -443 +443,7 @@
> +-	bin_name = argv[0];
> ++	/* Strip the path if any. */
> ++	const char *bin_name_slash = strrchr(argv[0], '/');

That doesn't address this case of `argv[0] == NULL`.  We'd also need to add `-D_GNU_SOURCE` or similar, so the overall simplification wouldn't be so big.
