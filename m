From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: init at 0.9.4
Date: Tue, 26 Jul 2022 03:23:54 +0000
Message-ID: <182661.rc929489713@nixpkgs.nixlore.dev>
In-Reply-To: <182661.rc929486969@nixpkgs.nixlore.dev>
References: <182661@nixpkgs.nixlore.dev> <182661.rc929486969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182661#discussion_r929489713
X-GitHub-Login: winterqt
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

Looking at `llvm-sys` and its build script now. They say that cross-compilation should theoretically work (but they haven't tested it), yet I don't see how it could work considering that they run the `llvm-config` binary...
