From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwru: init at 1.0.0
Date: Mon, 17 Jul 2023 12:33:29 +0000
Message-ID: <243638.rc1265290157@nixpkgs.nixlore.dev>
In-Reply-To: <243638.rc1265235142@nixpkgs.nixlore.dev>
References: <243638@nixpkgs.nixlore.dev> <243638.rc1265235142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243638#discussion_r1265290157
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +    mv vendor/github.com/cilium/ebpf/internal/cpu.go{.bak,}
> +  '';
> +
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-linkmode=external"

If I don't use it I get these errors on amd64:
```
runtime.gcdata: missing Go type information for global symbol .dynsym: size 72
runtime/cgo(.text): relocation target stderr not defined
runtime/cgo(.text): relocation target fwrite not defined
runtime/cgo(.text): relocation target __vfprintf_chk not defined
runtime/cgo(.text): relocation target fputc not defined
runtime/cgo(.text): relocation target abort not defined
runtime/cgo(.text): relocation target pthread_mutex_lock not defined
runtime/cgo(.text): relocation target pthread_cond_wait not defined
runtime/cgo(.text): relocation target pthread_mutex_unlock not defined
runtime/cgo(.text): relocation target pthread_cond_broadcast not defined
runtime/cgo(.text): relocation target pthread_create not defined
runtime/cgo(.text): relocation target nanosleep not defined
runtime/cgo(.text): relocation target pthread_detach not defined
runtime/cgo(.text): relocation target strerror not defined
runtime/cgo(.text): relocation target stderr not defined
runtime/cgo(.text): relocation target __fprintf_chk not defined
runtime/cgo(.text): relocation target abort not defined
runtime/cgo(.text): relocation target free not defined
runtime/cgo(.text): relocation target malloc not defined
runtime/cgo(.text): relocation target pthread_attr_init not defined
runtime/cgo(.text): relocation target pthread_attr_getstacksize not defined
```
