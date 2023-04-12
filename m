From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: don't inherit build hooks when building go-modules
Date: Wed, 12 Apr 2023 20:40:22 +0000
Message-ID: <225349.rc1164632264@nixpkgs.nixlore.dev>
In-Reply-To: <225349.patch.31e1e1e26f29@nixpkgs.nixlore.dev>
References: <225349@nixpkgs.nixlore.dev> <225349.patch.31e1e1e26f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225349#discussion_r1164632264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -20,6 +20,7 @@ In the following is an example expression using `buildGoModule`, the following a
>  
>    To obtain the actual hash, set `vendorHash = lib.fakeSha256;` and run the build ([more details here](#sec-source-hashes)).
>  - `proxyVendor`: Fetches (go mod download) and proxies the vendor directory. This is useful if your code depends on c code and go mod tidy does not include the needed sources to build or if any dependency has case-insensitive conflicts which will produce platform dependant `vendorHash` checksums.
> +- `modPostBuild`: Bash commands to run after the build of the go-modules executes `go mod vendor`, and before calculating fixed output derivation's `vendorHash` (or `vendorSha256`). Note that if you need this hook, you probably need to update `vendorHash` (or `vendorSha256`) attribute when changing it.

```suggestion
- `modPostBuild`: Shell commands to run after the build of the go-modules executes `go mod vendor`, and before calculating fixed output derivation's `vendorHash` (or `vendorSha256`). Note that if you change this attribute, you need to update `vendorHash` (or `vendorSha256`) attribute.
```
