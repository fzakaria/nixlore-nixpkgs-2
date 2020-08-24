From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Mon, 24 Aug 2020 12:54:55 +0000
Message-ID: <95536.c679108935@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-679108935
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Nah that's something different. What you're proposing seems to be just to `nix-build` the derivation (the `nix eval ...` command seems to be just `nix-instantiate`, and `nix-build`ing that is the same as `nix-build`ing the file directly). But that's not always possible (e.g. `mkShell` can't be built), but also the result of such a build won't depend on all build inputs. As an example, this `shell.nix`:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "test";
  unpackPhase = ":";
  dontBuild = true;
  buildInputs = [ hello ];
  installPhase = "touch $out";
}
```
Building that and looking at the things it depends on gives you:
```bash
$ nix-store -qR $(nix-build shell.nix)
/nix/store/qflg8wf892kgvxnn1s5bashrc6g1vc1y-test
```
So it doesn't depend on anything, consequently `hello` wouldn't be pushed to cachix.

Compare that with `inputDerivation`:
```bash
$ nix-store -qR $(nix-build default.nix -A inputDerivation)
/nix/store/r2nywq3ziag55zi6dqcxkpb6yla044kq-libunistring-0.9.10
/nix/store/arb8311fjm1dsrbsy8j7pdanwnz1qwxv-libidn2-2.3.0
/nix/store/mh78fk3x12q2a77srgkzv16h0irl8r61-glibc-2.31
[...]
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
/nix/store/ab1pfk338f6gzpglsirxhvji4g9w558i-hello-2.10
/nix/store/lk7r5rifwz6hhfsc0xqj88gg4ggnrxvx-test
```
This contains `hello` and everything else needed to start a `nix-shell`
