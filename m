From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Tue, 25 Aug 2020 14:05:21 +0000
Message-ID: <95536.c680046245@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-680046245
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 Nah that's something different. What you're proposing seems to be just to `nix-build` the derivation (the `nix eval ...` command seems to be just `nix-instantiate`, and `nix-build`ing that is the same as `nix-build`ing the file directly). But that's not always possible (e.g. `mkShell` can't be built), but also the result of such a build won't depend on all build inputs. As an example, this `shell.nix`:
>
> ```nix
> with import <nixpkgs> {};
> stdenv.mkDerivation {
>   name = "test";
>   unpackPhase = ":";
>   dontBuild = true;
>   buildInputs = [ hello ];
>   installPhase = "touch $out";
> }
> ```
>
> Building that and looking at the things it depends on gives you:
>
> ```shell
> $ nix-store -qR $(nix-build shell.nix)
> /nix/store/qflg8wf892kgvxnn1s5bashrc6g1vc1y-test
> ```
>
> So it doesn't depend on anything, consequently `hello` wouldn't be pushed to cachix.
>
> Compare that with `inputDerivation`:
>
> ```shell
> $ nix-store -qR $(nix-build default.nix -A inputDerivation)
> /nix/store/r2nywq3ziag55zi6dqcxkpb6yla044kq-libunistring-0.9.10
> /nix/store/arb8311fjm1dsrbsy8j7pdanwnz1qwxv-libidn2-2.3.0
> /nix/store/mh78fk3x12q2a77srgkzv16h0irl8r61-glibc-2.31
> [...]
> /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
> /nix/store/ab1pfk338f6gzpglsirxhvji4g9w558i-hello-2.10
> /nix/store/lk7r5rifwz6hhfsc0xqj88gg4ggnrxvx-test
> ```
>
> This contains `hello` and everything else needed to start a `nix-shell`

The following works for me:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

mkShell {
  buildInputs = [ hello ];
}
```
```console
$ nix-store -qR $(nix eval --raw --impure --expr '((import ./shell.nix {}).drvPath)') 
/nix/store/01n3wxxw29wj2pkjqimmmjzv7pihzmd7-which-2.21.tar.gz.drv
/nix/store/03f77phmfdmsbfpcc6mspjfff3yc9fdj-setup-hook.sh
/nix/store/064jmylcq7h6fa5asg0rna9awcqz3765-0001-x86-Properly-merge-GNU_PROPERTY_X86_ISA_1_USED.patch
/nix/store/b7irlwi2wjlx5aj1dghx4c8k3ax6m56q-busybox.drv
/nix/store/bzq60ip2z5xgi7jk6jgdw8cngfiwjrcm-bootstrap-tools.tar.xz.drv
/nix/store/wzdwpgqf2384hr2npma78mqillg5lv08-unpack-bootstrap-tools.sh
/nix/store/0zhkga32apid60mm7nh92z2970im5837-bootstrap-tools.drv
/nix/store/2adm9mf4gs34vbn1js65v90yq6v9i12p-attr-2.4.48.tar.gz.drv
/nix/store/34vpnpik7b1fb91gwv8pfw7s7v8yir01-gettext-0.21.tar.gz.drv
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
...
/nix/store/xdvhdjkpbdikmyarlhipyzxxlpiw9dra-nix-shell.drv
```
The derivation file always depends on all build inputs.
