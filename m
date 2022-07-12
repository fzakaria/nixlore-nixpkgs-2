From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 04:53:16 +0000
Message-ID: <181009.c1181312888@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181312888
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can reproduce the error from pinpox/lollypops#2 (no `hostName`), adding a defaultText to the option there fixes that. the problem there seems to be that `hostName` is defined in a lazy-docs module but all user modules are eager-docs, so this default can't be evaluated because the module `hostName` is defined in won't be loaded when the dependent default is evaluated. the error is a compounding of multiple factors:

* `buildDocsInSandbox` is ignored for user modules
* user modules can reference lazy-docs attributes in their docs without having to provide a `defaultText` or similar
* we can't reliably add error detection for these cases without undoing much of the savings the split build provides

setting `documentation.nixos.options.splitBuild = false` in addition to `documentation.nixos.includeAllModules = true` makes the `hostName` error go away.

we were able to reproduce the infinite recursion by setting `includeAllModules` on `kartoffel`. in that case it really is a problem with using module arguments for things they aren't very good at, the way around that would (in this special case!) be to add the `restic-exporter` import to the unconditional import list in `flake.nix`

> Also pinging @pennae as he might be able to help with this.

they
