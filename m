From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 03 Jun 2022 22:46:44 +0000
Message-ID: <176158.rc889400705@nixpkgs.nixlore.dev>
In-Reply-To: <176158.patch.c1eaa298c7ca@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev> <176158.patch.c1eaa298c7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#discussion_r889400705
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -58,12 +73,16 @@ stdenv.mkDerivation rec {
> [...]
>        "-DLIBBCC_INCLUDE_DIRS=${bcc}/include"
> +      "-DINSTALL_EXAMPLES=OFF"
>      ];
>  
> -  # nuke the example/reference output .txt files, for the included tools,
> -  # stuffed inside $out. we don't need them at all.
> +  # Pull BPF scripts into $PATH (next to their bcc program equivalents), but do
> +  # not move them to keep `${pkgs.bpftrace}/share/bpftrace/tools/...` working.

We don't have anything using these paths in nixpkgs.
Users could depend on it in their repos/scripts but I think it's fine to just move them with a note in next releases notes -- the tools are mostly here for interactive use and not really thought out for scripting in the first place so the impact should be minimal... hopefully? Better than having to keep the links forever anyway.
