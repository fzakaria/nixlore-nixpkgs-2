From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas does not cross-compile
Date: Tue, 04 Apr 2023 20:08:52 +0000
Message-ID: <224490.c1496535606@nixpkgs.nixlore.dev>
In-Reply-To: <224490@nixpkgs.nixlore.dev>
References: <224490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224490#issuecomment-1496535606
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doas` cross compiles for me just fine:

```
$ nix-build -A pkgsCross.aarch64-multiplatform-musl.doas
/nix/store/lz44law50ipjjindnlasrm8b605fp8yn-doas-aarch64-unknown-linux-musl-6.8.2
$ nix-build -A pkgsCross.aarch64-multiplatform.doas
/nix/store/nizpkqa1xiijnj8fqdzv6wcz5n1j2cnf-doas-aarch64-unknown-linux-gnu-6.8.2
$ git rev-parse HEAD
74c56f2e51d08f0196ed48d32e01d5d408e64451
```

@dsalaza4 Can you confirm if cross-compilation is still broken for you on the latest `master`?

---

@jpverde I wouldn't expect `nix-shell -p doas` to work on a Macbook considering the package only supports Linux: 

https://github.com/NixOS/nixpkgs/blob/74c56f2e51d08f0196ed48d32e01d5d408e64451/pkgs/tools/security/doas/default.nix#L57
