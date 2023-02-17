From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Fri, 17 Feb 2023 23:03:05 +0000
Message-ID: <215715.c1435376642@nixpkgs.nixlore.dev>
In-Reply-To: <215715@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#issuecomment-1435376642
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -f . "pkgsCross.aarch64-multiplatform.wrapGAppsHook.tests" --keep-going` passes other than

```
basic-contains-gdk-pixbuf> FAIL: basic-contains-gdk-pixbuf: The file “/nix/store/faxhx93d6qvizzwnw2g548pzj5sxmrwn-basic-aarch64-unknown-linux-gnu/bin/foo” should include a line containing “GDK_PIXBUF_MODULE_FILE” that also contains “/nix/store/sir0dnzpqpfl1fmx2lpv2lwjcvy17dzc-librsvg-aarch64-unknown-linux-gnu-2.55.1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache”.
```
due to https://github.com/NixOS/nixpkgs/blob/2ea8b001f6ba09cc6eb9a30f4e117cbc3ec5afe2/pkgs/development/libraries/librsvg/default.nix#L121-L126
