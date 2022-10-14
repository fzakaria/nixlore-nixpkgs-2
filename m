From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-tools: init at 3.0.2
Date: Fri, 14 Oct 2022 20:58:15 +0000
Message-ID: <187997.rc996149665@nixpkgs.nixlore.dev>
In-Reply-To: <187997.patch.89ac27ffeb15@nixpkgs.nixlore.dev>
References: <187997@nixpkgs.nixlore.dev> <187997.patch.89ac27ffeb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187997#discussion_r996149665
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ripe-atlas-tools/default.nix b/pkgs/tools/networking/ripe-atlas-tools/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    requests
> +    tzlocal
> +    pyyaml
> +    pyopenssl
> +  ];
> +
> +  preBuild = ''
> +    echo "RIPE Atlas Tools [NixOS ${lib.trivial.version}] ${version}" > ripe/atlas/tools/user-agent

is the lib.trivial.version truly needed because now the hash of the derivation changes with every new commit
```
nix-repl> lib.trivial.version
"22.11.git.f01fe92ef7a"
```

```
$ ./maintainers/scripts/rebuild-amount.sh  --print HEAD~2
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      1 x86_64-darwin
      4 x86_64-linux

hadoop2.x86_64-linux                                                                                                    /nix/store/jks22jcyrjq0dv1cv9r94s0r0jb8g71g-hadoop-2.10.2
hadoop_3_2.x86_64-linux                                                                                                 /nix/store/dd43739y90v092q75njcpkmymc2wyfij-hadoop-3.2.4
nixos-install-tools.x86_64-linux                                                                                        /nix/store/mik0l9v9qkd7sxflhyf5x1y12vhrpzfc-nixos-install-tools-22.11.git.f01fe92ef7a
ripe-atlas-tools.x86_64-darwin                                                                                          dist=/nix/store/ygnvmrglykq01jnnc9sk3ckra3fy1y2v-ripe-atlas-tools-3.0.2-dist;/nix/store/7sp2maasq6dcvp4cabdd1p8370yzxgqs-ripe-atlas-tools-3.0.2
ripe-atlas-tools.x86_64-linux                                                                                           dist=/nix/store/kfvmchwhcxdkangjb1dn15x7nry4qlkz-ripe-atlas-tools-3.0.2-dist;/nix/store/zfv63zfknp0jlmnr1h2b3zv1v7g3az79-ripe-atlas-tools-3.0.2
```

Would `lib.versions.majorMinor lib.trivial.version` suffice

```
nix-repl> lib.versions.majorMinor lib.trivial.version
"22.11"
```
