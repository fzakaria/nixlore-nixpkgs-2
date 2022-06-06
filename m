From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-lsp: use buildGoModule
Date: Mon, 06 Jun 2022 22:33:43 +0000
Message-ID: <176616.c1148000721@nixpkgs.nixlore.dev>
In-Reply-To: <176616@nixpkgs.nixlore.dev>
References: <176616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176616#issuecomment-1148000721
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not possible because of [this snippet](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L103-L106).

If I try to explicitly specify `vendorSha256` without enabling `deleteVendor`, I'll just get an error:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/0psn9dl7sqbl31kfc72rfzi4nfjg58zl-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
vendor folder exists, please set 'vendorSha256 = null;' in your expression
```
