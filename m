From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwru: init at 1.0.0
Date: Mon, 17 Jul 2023 14:16:50 +0000
Message-ID: <243638.rc1265436363@nixpkgs.nixlore.dev>
In-Reply-To: <243638.rc1265399874@nixpkgs.nixlore.dev>
References: <243638@nixpkgs.nixlore.dev> <243638.rc1265399874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243638#discussion_r1265436363
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  buildInputs = [ stdenv.cc.libc.static libpcap ];
> +
> +  preBuild = ''
> +    echo "0-3" > system-cpu-possible
> +    sed -i.bak vendor/github.com/cilium/ebpf/internal/cpu.go \
> +      -e "s|/sys/devices/system/cpu/possible|$(realpath system-cpu-possible)|"
> +
> +    env TARGET_GOARCH=${goArch} \

I get this error if I don't set it:
```
       > Generating for
       > Supported targets:
       >    bpf
       >    bpfel
       >  bpfeb
       >  386
       >    amd64
       >  arm
       >    arm64
       >  arm64be
       >        armbe
       >  ppc64
       >  ppc64le
       >        s390
       >   s390x
       >  sparc
       >  sparc64
       >
       > Error: "": unsupported target
```
