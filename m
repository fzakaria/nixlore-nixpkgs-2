From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: init at 0.9.4
Date: Tue, 26 Jul 2022 03:25:29 +0000
Message-ID: <182661.rc929490328@nixpkgs.nixlore.dev>
In-Reply-To: <182661.rc929486969@nixpkgs.nixlore.dev>
References: <182661@nixpkgs.nixlore.dev> <182661.rc929486969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182661#discussion_r929490328
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bpf-linker/default.nix b/pkgs/development/tools/bpf-linker/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Simple BPF static linker";
> +    homepage = "https://github.com/aya-rs/bpf-linker";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ nickcao ];
> +    # llvm-sys crate locates llvm by calling llvm-config
> +    # which is not available when cross compiling

It could work if we provide a wrapper script for llvm-config, which in turn calls llvm-config-native instead, but I don't think that worth the effort.
