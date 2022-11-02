From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] nixos/cachix-watch-store: fix missing reference to the module
Date: Wed, 02 Nov 2022 20:17:40 +0000
Message-ID: <199193.c1301178688@nixpkgs.nixlore.dev>
In-Reply-To: <199193@nixpkgs.nixlore.dev>
References: <199193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199193#issuecomment-1301178688
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to rebuild NixOS since that commit:

`error: attribute 'mdDoc' missing`

```
error: builder for '/nix/store/q5p9c2y8xr6m112l0ax5jskp7l22kwv2-lazy-options.json.drv' failed with exit code 1;
       last 10 log lines:
       >
       >            15|       type = types.str;
       >            16|       description = lib.mdDoc "Cachix binary cache name";
       >              |       ^
       >            17|     };
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
       >
       > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
       >
       For full logs, run 'nix log /nix/store/q5p9c2y8xr6m112l0ax5jskp7l22kwv2-lazy-options.json.drv'.
error: 1 dependencies of derivation '/nix/store/zyqin8n7qbsvc9vaa45khp0ww3176d55-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r0wdy7sdmmvqxx6q1pziaffs9gws60a1-options.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ia0i8jxcyvv670dcrqgdb7apk17v0wp5-options-docbook.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y36sx89s6a9qkpc1r6cslsqpha069lb2-generated-docbook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3cg81dg4xlbizrm1gmi3iyx335vgzzir-nixos-manual-combined.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l6fk0v3p1ghp79k0z8zpz37g0w6hc808-nixos-manpages.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1l6m0387gp05h9sahj914z3s3ksq18rp-nixos-manual-html.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ivygx8x12lnjabfsrg029b4xq8z31v66-system-path.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-linux-6.0.6.drv-2/linux-6.0.6/arch': Directory not empty
error: 1 dependencies of derivation '/nix/store/i1vyff28rd672s3rqflv76mn5yyhrk4s-nixos-system-assets-22.05pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hswif75na4s3r7by4i2nnk9inw7wl7mv-deploy-assets.drv' failed to build
```

`lib.mdDoc` seems to be only present on master.
