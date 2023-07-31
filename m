From: "randymarsh77" <randymarsh77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: No module named 'azure.keyvault.keys'
Date: Mon, 31 Jul 2023 23:29:45 +0000
Message-ID: <167177.c1659345139@nixpkgs.nixlore.dev>
In-Reply-To: <167177@nixpkgs.nixlore.dev>
References: <167177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167177#issuecomment-1659345139
X-GitHub-Login: randymarsh77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates on this? I applied the [linked PR](https://github.com/NixOS/nixpkgs/pull/167248) to my local copy of nixpkgs, resolved a trivial conflict, and `az keyvault X` is working again. The PR seems to have stagnated, but this is still an issue AFAICT.

My repro:

```
$ az keyvault secret --help
The command failed with an unexpected error. Here is the traceback:
No module named 'azure.keyvault.secrets'
[truncated]
```

Local copy of nixpkgs was updated to then latest on master (today): [de72df367566658cef90fecade0255e5259ad740](https://github.com/NixOS/nixpkgs/commit/de72df367566658cef90fecade0255e5259ad740) 

System info:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - channels(matt.preucil): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
