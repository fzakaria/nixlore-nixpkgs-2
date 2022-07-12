From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 10:48:29 +0000
Message-ID: <181009.c1181608875@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181608875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae

> in your case you are passing a module in through `specialArgs`, but there's a circular dependency if you fully evaluate `options` because each module argument can be sourced _either_ from `specialArgs` _or_ from `_module.args`.

`specialArgs` takes priority and the module system takes care not to depend on `attrNames _module.args`, so that `imports` resolution is lazy in `_module.args`, as long as all module arguments required by the modules themselves for `imports` resolution are available in `specialArgs`.

Corollarily, the circular dependency only occurs when `specialArgs` is incomplete.
