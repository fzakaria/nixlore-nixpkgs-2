From: "beatrixada" <beatrixada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt5 now uses makeScopeWithSplicing which does not have "overrideScope'"` warning during `nix search`
Date: Sat, 05 Aug 2023 21:12:23 +0000
Message-ID: <242320.c1666608090@nixpkgs.nixlore.dev>
In-Reply-To: <242320@nixpkgs.nixlore.dev>
References: <242320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242320#issuecomment-1666608090
X-GitHub-Login: beatrixada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming I have this problem on macOS: 

```shell
❯ nix search nixpkgs elixir_1_14
* legacyPackages.aarch64-darwin.elixir_1_14 (1.14.5)
  A functional, meta-programming aware language built on top of the Erlang VM
trace: warning: qt5 now uses makeScopeWithSplicing which does not have "overrideScope'", use "overrideScope".
```

```shell
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/2wd61pibk5nrw66qprzpwgwvnv2z9wps-source`
```
