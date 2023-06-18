From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-langservers-extracted: repackage with buildNpmPackage
Date: Sun, 18 Jun 2023 19:15:13 +0000
Message-ID: <234888.c1596240808@nixpkgs.nixlore.dev>
In-Reply-To: <234888@nixpkgs.nixlore.dev>
References: <234888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234888#issuecomment-1596240808
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is vscode dependency necessary here? Now it requires to enable unfree packages in order to build it.

Unless vscodium exposes the servers (it might, but that's a deviation from what this package is upstream), vscode is necessary.

Upstream builds the latest vscode and pulls the language servers from it. It doesn't actually have the source for the servers or have them as dependencies, it extracts them from the vscode build (hence the name) and thinly wraps them. This is always how the package worked, it was just broken before (apparently since it was first added to `nodePackages`). If you thought you were using `vscode-langservers-extended` prior to this, you were mistaken because the binaries were never *actually* built. Unfortunately, this package worked it's way into Doom Emacs documentation, which doesn't realize this. That's probably where most people discover it.

Now, Microsoft does actually [publish the language servers individually](https://www.npmjs.com/search?q=vscode%20languageservice), and they *do* get updated (despite the claims of upstream, which are, ironically, dated). They are also all MIT. It's probably better to toss them in `nodePackages` (they use yarn) and use them instead, eventually deprecating this package as redundant.
