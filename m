From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-system-extensions: WIP
Date: Thu, 02 Dec 2021 14:48:20 +0000
Message-ID: <148235.c984695937@nixpkgs.nixlore.dev>
In-Reply-To: <148235@nixpkgs.nixlore.dev>
References: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235#issuecomment-984695937
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @turion and @Synthetica9  and thanks for taking some time looking at this.

@turion :

The C code is only for  `pkgs/build-support/libredirect-self` which represents the failed attempt at avoiding the big electron copy working around the current impossibility to parameterize electron with its resource directory (see <https://github.com/electron/electron/issues/31121>). This is **not currently used** (commented out code marked as "TODO") and in the current state of things, we simply accept the big 126MiB electron copy. So if ultimately not needed, I will be happy to get rid of it ;). Note however that this ld preload lib is already tested (see its [`test.c`](https://github.com/NixOS/nixpkgs/blob/461dd5dcaa1dc0dd10617bb8d69fbb049d801628/pkgs/build-support/libredirect-self/test.c) module).

This is currently a draft, my intention was to *get some help making this work without have to create an electron copy* (i.e: reuse the existing copy).

A much simpler (less efficient but most likely more robust) approach would be to simply integrate this to the existing vscode derivation adding a `extraBuiltInExtensions` parameter right there and merge these with existing builtin extensions under `$out/lib/vscode/resources/app/extensions`. However, the **downside would be** that every time the set of builtin / system extensions would be changed, **a new copy of the entire vscode derivation would be created in the nix store**.

@Synthetica9:

 > Is this also possible with VSCodium?

Most likely, I assume it uses the same extension mechanism and electron.

> If so; we should probably also test this with a NixOS test.

That would be nice once converging once a final acceptable solution if picked. Remember, this is merely a draft. I would be interested in the approach you would use to automate the check that vscode still works and that the extensions were effectively loaded  (vscode being a gui).
