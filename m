From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Mon, 28 Mar 2022 18:08:37 +0000
Message-ID: <164664.c1080977348@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080977348
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. So the problem I'm having seems to be a different problem from the `propagatedBuildInputs` issue. I'm working with 21.11, and I still have issues with linking (not with finding ocamlbuild):

```
+ /bin/ocamlopt.opt unix.cmxa QuickChick7e0c86.cmx -o QuickChick7e0c86.native
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_dlopen':
(.text.caml_dlopen+0x14): undefined reference to `dlopen'
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_dlclose':
(.text.caml_dlclose+0x6): undefined reference to `dlclose'
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_dlsym':
(.text.caml_dlsym+0x6): undefined reference to `dlsym'
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_globalsym':
(.text.caml_globalsym+0xb): undefined reference to `dlsym'
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_dlerror':
(.text.caml_dlerror+0x6): undefined reference to `dlerror'
collect2: error: ld returned 1 exit status
```

It looks like `ocamlbuild` is ultimately calling `ld` which is trying to find libraries in `/usr/lib/ocaml` (which does exist on my system), and maybe there's a mismatch there? So, this seems like an issue of `ocamlbuild` not being wrapped or sandboxed enough (as vgbl mentioned?), and maybe that's why it's working on NixOS, but not nix running on a normal linux system that also has `ocaml` installed?

That's probably also why `nix build` works for me, and `nix develop` doesn't, because `nix build` is more "sandboxed"?
