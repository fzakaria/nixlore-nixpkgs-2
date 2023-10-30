From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building aarch64-unknown-linux-musl-binutils deriviation on Darwin aarch64
Date: Mon, 30 Oct 2023 18:09:46 +0000
Message-ID: <163684.c1785783742@nixpkgs.nixlore.dev>
In-Reply-To: <163684@nixpkgs.nixlore.dev>
References: <163684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163684#issuecomment-1785783742
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled on this trying to cross compile this combination, and I can confirm that the following builds (recent nixpkgs).

```bash
nix build -L 'github:NixOS/nixpkgs/6500b4580c2a1f3d0f980d32d285739d8e156d92#pkgsCross.aarch64-multiplatform-musl.gccStdenv'
```

I haven't confirmed the result works, but this can probably be closed?

Here's `nix-info -m`.

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs-21.11pre300649.3e0ce8c5d47"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
