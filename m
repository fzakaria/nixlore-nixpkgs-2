From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeSetupHook broken in __structuredAttrs __bootPackages
Date: Fri, 30 Jun 2023 16:35:22 +0000
Message-ID: <240753.c1614902499@nixpkgs.nixlore.dev>
In-Reply-To: <240753@nixpkgs.nixlore.dev>
References: <240753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240753#issuecomment-1614902499
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok good the issue is not actually that complicated since it happens in `nix build --impure --expr "with import ./. { }; updateAutotoolsGnuConfigScriptsHook.overrideAttrs (_: { __structuredAttrs = true; })"` too, so it's just a issue of substitutions not being in env attrset
