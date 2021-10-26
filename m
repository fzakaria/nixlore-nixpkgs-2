From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable evaluation broken on Hydra (error: [json.exception.type_error.302] type must be string, but is null)
Date: Tue, 26 Oct 2021 03:36:41 +0000
Message-ID: <142918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142918
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors

```
error: [json.exception.type_error.302] type must be string, but is null
```

This is the same meaningless error message that’s bitten us [several times before](https://github.com/NixOS/nixpkgs/issues?q=%22json.exception.type_error.302%22). An attempt was made to replace it with a useful error message in NixOS/hydra#825, but that was reverted in NixOS/hydra#1047. It looks like there’s another attempt pending in NixOS/hydra#1025.

I was able to locally reproduce the error with `nix-shell -p hydra-unstable --run 'hydra-eval-jobs -I . nixos/release-combined.nix --verbose'`, and spent a day bisecting it to commit d76a91b1ba07288f25db65144ac89f3032b02d82 “source-sans-pro: 3.006 -> 3.046” (#142434). Probably related: #142864 “nixos/gnome: remove alias reference to source-sans-pro”.

Cc @marsam @SuperSandro2000 @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142918
