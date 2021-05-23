From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 20:25:37 +0000
Message-ID: <121583.c846619821@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-846619821
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified `nix-prefetch-openvsx` and `nix-prefetch-vscode-mktplc` to correctly delete the temporary directory.

The original way to handle exit in the `update_installed_exts.sh` only handles SIGINT (Ctrl-c) and successful exit, and will also delete the temporary directory used by another instance of this program.
