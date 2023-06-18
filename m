From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: init at 0.0.6.1+2023-06-18
Date: Sun, 18 Jun 2023 19:55:58 +0000
Message-ID: <237664.rc1233368752@nixpkgs.nixlore.dev>
In-Reply-To: <237664.rc1233229133@nixpkgs.nixlore.dev>
References: <237664@nixpkgs.nixlore.dev> <237664.rc1233229133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237664#discussion_r1233368752
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    autoPatchelfHook
> +    cmake
> +    pkg-config
> +    python3
> +  ];
> +
> +  autoPatchelfIgnoreMissingDeps = [
> +    "libgcc_s.so.1"

```
$ nix-locate --top-level libgcc_s.so.1
remarkable2-toolchain.out                       120,392 r /nix/store/5aalvma9rm7h6k9892dd37h2n20dn943-remarkable2-toolchain-3.1.2/sysroots/cortexa7hf-neon-remarkable-linux-gnueabi/lib/libgcc_s.so.1
remarkable2-toolchain.out                       100,696 r /nix/store/5aalvma9rm7h6k9892dd37h2n20dn943-remarkable2-toolchain-3.1.2/sysroots/x86_64-codexsdk-linux/lib/libgcc_s.so.1
remarkable-toolchain.out                        116,300 r /nix/store/0wxz8w44xmy689fh2fi62r3xrrw0mqp6-remarkable-toolchain-3.1.2/sysroots/cortexa9hf-neon-remarkable-linux-gnueabi/lib/libgcc_s.so.1
remarkable-toolchain.out                        100,696 r /nix/store/0wxz8w44xmy689fh2fi62r3xrrw0mqp6-remarkable-toolchain-3.1.2/sysroots/x86_64-codexsdk-linux/lib/libgcc_s.so.1
julia_18-bin.out                                578,744 x /nix/store/shk9wn0a1gdcb59nyr4clfy6srkpz8xr-julia-bin-1.8.5/lib/julia/libgcc_s.so.1
julia.out                                       141,696 x /nix/store/4jy2gcc6hcpzj61z984yn7pa27zy4scl-julia-1.9.1/lib/julia/libgcc_s.so.1
julia_18.out                                    141,696 x /nix/store/31awcfcy615yr32hxyzq24dkzyryk2b5-julia-1.8.5/lib/julia/libgcc_s.so.1
julia-lts.out                                   758,680 x /nix/store/njwlrj5r130czsxvhxwfmn0yhg1njxlj-julia-bin-1.6.6/lib/julia/libgcc_s.so.1
julia-bin.out                                   578,744 x /nix/store/wfbk3pn2clcaagmcbp74ana4djngnp06-julia-bin-1.9.1/lib/julia/libgcc_s.so.1
gcc-unwrapped.libgcc                            141,696 r /nix/store/v75y3qd2i450dgpmd2i9qk9vwmn0qmrh-gcc-12.3.0-libgcc/lib/libgcc_s.so.1
gcc-unwrapped.lib                                     0 s /nix/store/n7pvb7gdf1g6dvj7sl92i882qjl4kyx9-gcc-12.3.0-lib/lib/libgcc_s.so.1
```

So it looks like you need to add `gcc-unwrapped.libgcc` to the `buildInputs`.
