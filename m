From: "reversebeginner" <reversebeginner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make vendorSha256 or vendorHash optional in buildGoModule
Date: Tue, 16 Aug 2022 07:56:25 +0000
Message-ID: <186910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186910
X-GitHub-Login: reversebeginner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kinda see why we need to specify the vendor hash, it's for validation purposes. But if we look at this [FAQ](https://github.com/golang/go/wiki/Modules#is-gosum-a-lock-file-why-does-gosum-include-information-for-module-versions-i-am-no-longer-using) from Go repository, `go.mod` provide enough information for 100% reproducible builds while `go.sum` provide expected cryptographic checksums for validation purposes.

So I propose to change `vendorSha256` or `vendorHash` in `buildGoModule` to **optional** (or even removed if possible) since it's unnecessary as `go.sum` already does the job.

**Reference code:**

https://github.com/NixOS/nixpkgs/blob/985524984f344a382519416f42f562eae165ddfb/pkgs/build-support/go/module.nix#L61-L62

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186910
