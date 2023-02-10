From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Fri, 10 Feb 2023 03:01:20 +0000
Message-ID: <211321.c1425109462@nixpkgs.nixlore.dev>
In-Reply-To: <211321@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#issuecomment-1425109462
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta -- ah, thanks, I think there may have been a small confusion. The patch that I have written for this PR tries to fix `vadimcn.vscode-lldb`, which is not the same as `llvm-org.lldb-vscode`. The latter value, which you tested and which I agree is broken is defined by https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/default.nix#L3049 to be:

```nix
llvm-org.lldb-vscode = llvmPackages_8.lldb;
```

which is from many years ago and which I haven't looked into the history of.

(Also, for clarity, I think the right way to approach testing this PR is not directly via `nix run` but instead to test `vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ vadimcn.vscode-lldb ]; }` (likely also with `matklad.rust-analyzer` or some other analogous rust tooling).
