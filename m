From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Sat, 15 Aug 2020 22:21:05 +0000
Message-ID: <95536.c674452795@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-674452795
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria Here's an example I made up, `shell.nix` in this PR's root:
```nix
with import ./. {};

let
  dep = runCommand "dep" {
    outputs = [ "out" "bin" ];
  } ''
    mkdir -p $out $bin/bin
    echo out > $out/out
    echo bin > $bin/bin/bin
  '';
in

stdenv.mkDerivation {
  name = "test";
  buildInputs = [ dep.out ];
}
```

Then the `inputDerivation` doesn't contain the `bin` output, while the `nix-store --references` query does: 
```
$ nix-store -qR $(nix-build shell.nix -A inputDerivation) | grep dep
/nix/store/lgs9qbx2y3qrgdhr1ch3ndc86r55wf80-dep

$ nix-store --query --references $(nix-instantiate shell.nix) | \
  xargs nix-store --realise | \
  xargs nix-store --query --requisites | \
  grep dep
/nix/store/djxdfp8ir3921yqxbgqgfr62i8dyxvz6-dep-bin
/nix/store/lgs9qbx2y3qrgdhr1ch3ndc86r55wf80-dep
```
