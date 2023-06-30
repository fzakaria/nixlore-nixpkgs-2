From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bpftune: init at unstable-2023-07-14, nixos/bpftune: init
Date: Fri, 30 Jun 2023 01:07:26 +0000
Message-ID: <240452.rc1247300154@nixpkgs.nixlore.dev>
In-Reply-To: <240452.rc1246650357@nixpkgs.nixlore.dev>
References: <240452@nixpkgs.nixlore.dev> <240452.rc1246650357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240452#discussion_r1247300154
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftune/default.nix b/pkgs/os-specific/linux/bpftune/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --replace /usr/sbin/bpftune "$out/bin/bpftune"
> +    substituteInPlace include/bpftune/libbpftune.h \
> +      --replace /usr/lib64/bpftune/       "$out/lib/bpftune/" \
> +      --replace /usr/local/lib64/bpftune/ "$out/lib/bpftune/"
> +  '';
> +
> +  nativeBuildInputs = [
> +    clang

clang is only used for compiling the eBPF programs, I think this might not worth it?
