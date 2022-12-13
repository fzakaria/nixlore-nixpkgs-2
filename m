From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Tue, 13 Dec 2022 15:56:51 +0000
Message-ID: <205080.c1348878453@nixpkgs.nixlore.dev>
In-Reply-To: <205080@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#issuecomment-1348878453
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Some notes for reviewers)

Ofborg failures are (hopefully) not related to this bump:
https://hydra.nixos.org/job/nixpkgs/trunk/vscode-extensions.vadimcn.vscode-lldb.x86_64-darwin
https://github.com/NixOS/nixpkgs/pull/159220#issuecomment-1036231572

To test some extensions, e.g. `vscode-extensions.vadimcn.vscode-lldb`, use
```
nix-build -I nixpkgs=. -E 'with import <nixpkgs> { config = { allowUnfree = true; }; }; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ vadimcn.vscode-lldb ]; }'
```
**Don't just** `nix-build -A vscode-extensions.vadimcn.vscode-lldb`, e.g. the former will fail to eval on ca331f365ab2045c452f20dba71e54a2b6ee1d59 but the latter does build.

I haven't tested all manually packaged extensions yet.
