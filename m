From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: 12 -> 13
Date: Mon, 01 Nov 2021 20:22:49 +0000
Message-ID: <140783.c956562034@nixpkgs.nixlore.dev>
In-Reply-To: <140783@nixpkgs.nixlore.dev>
References: <140783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140783#issuecomment-956562034
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I lost track of this and just realized that this is much easier to test without `mesa`:
```
1 package added:
lldb_12 (init at 12.0.1)

16 packages updated:
bat-extras-prettybat ccls clang-analyzer (12.0.1 → 13.0.0) clangAnalyzer (12.0.1 → 13.0.0) clang-tools (12.0.1 → 13.0.0) cloudcompare-unstable google-cloud-cpp lldb (12.0.1 → 13.0.0) mold pdal python3.8-tiledb python3.9-tiledb rust-bindgen tiledb umr-unstable vscode-extension-ms-vscode-cpptools

1 package removed:
lldb (†13.0.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/rev-7391dced595b7484f90b6f580b6eb879dfe66e4c/build.nix
2 packages marked as broken and skipped:
python38Packages.tiledb python39Packages.tiledb

14 packages built:
bat-extras.prettybat ccls clangAnalyzer clang-tools cloudcompare google-cloud-cpp lldb lldb_12 mold pdal rust-bindgen tiledb umr vscode-extensions.ms-vscode.cpptools
```

This should be good to go then :)
