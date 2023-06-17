From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: add vscode-with-extensions compatibility
Date: Sat, 17 Jun 2023 18:14:48 +0000
Message-ID: <192889.c1595822738@nixpkgs.nixlore.dev>
In-Reply-To: <192889@nixpkgs.nixlore.dev>
References: <192889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192889#issuecomment-1595822738
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and nix pilled. Test:

    NIXPKGS_ALLOW_INSECURE=1 nix build --expr 'with (builtins.getFlake "github:pbsds/nixpkgs/code-server-ext-compat").legacyPackages.x86_64-linux; vscode-with-extensions.override { vscode=code-server; }' --impure
