From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: repackage using buildNpmPackage
Date: Tue, 02 May 2023 18:21:54 +0000
Message-ID: <229512.c1531942033@nixpkgs.nixlore.dev>
In-Reply-To: <229512@nixpkgs.nixlore.dev>
References: <229512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229512#issuecomment-1531942033
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've overwritten your previous package derivation in `pkgs/development/tools/documentation/antora/default.nix`, which looked like it just linked the `@antora/site-generator-default` with the `node2nix` generated package, but the `buildNpmPackage` builder builds that one as well by default.

That also makes me realise there's still `@antora/site-generator-default` in `node-packages.json`, but it gets built here. `@antora/site-generator-default` itself does not provide any binaries, so it might be worth deleting it from `node-packages.json` as well?
