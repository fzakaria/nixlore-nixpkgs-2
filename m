From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: move to nodejs-14_x, regenerate
Date: Tue, 07 Dec 2021 12:22:09 +0000
Message-ID: <149120.c987876273@nixpkgs.nixlore.dev>
In-Reply-To: <149120@nixpkgs.nixlore.dev>
References: <149120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149120#issuecomment-987876273
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fix the rust-analyzer build failure in https://github.com/oxalica/nixpkgs/commit/3a85e137814345167641cb6ace0d255f4db8d6fa . Please `cherry-pick` into this PR.

I seems more like a workaround since it's actually `keytar`, a transitive dependency of `vsce`, fails to compile some C code. The issue would affect all packages have `keytar` in their closure. I'm not sure how to mark these dependencies on `keytar` directly. It's deep in the closure and could not be simply overrided in `pkgs/development/node-packages/default.nix`.
