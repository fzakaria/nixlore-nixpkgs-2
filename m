From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Mon, 28 Mar 2022 16:39:50 +0000
Message-ID: <164664.c1080889241@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080889241
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I’m trying to say is that QuickChick fails because it cannot find `ocamlbuild` (or finds the wrong one that is by accident in your path). Giving more arguments to `ocamlbuild` cannot help (or only by accident).

QuickChick depends at runtime on OCaml, ocamlbuild, and perl. After investigation, I think it’s not an upstream problem but a pure nix issue. Common fixes are either wrapping the binary (sounds hard here because it’s a dynamically loaded library) or patching the calls to external programs to use absolute paths or propagating the inputs (when that makes sense).
