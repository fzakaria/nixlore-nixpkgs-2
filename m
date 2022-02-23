From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add extraGrammars attribute
Date: Wed, 23 Feb 2022 03:44:55 +0000
Message-ID: <161456.c1048424004@nixpkgs.nixlore.dev>
In-Reply-To: <161456@nixpkgs.nixlore.dev>
References: <161456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161456#issuecomment-1048424004
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would like to extend grammars with something like this (replace with `fetchFromGitHub` later), but I get the following error message:
```
❯ nix build --file promela-tree-sitter.nix --show-trace && tree result | grep promela
error: cannot coerce a set to a string

       at /Users/siraben/Git/forks/nixpkgs/promela-tree-sitter.nix:5:3:

            4|   inherit (darwin.apple_sdk.frameworks) Security;
            5|   extraGrammars = {
             |   ^
            6|     tree-sitter-promela = {

       … while evaluating the attribute 'extraGrammars' of the derivation 'grammars'

       at /Users/siraben/Git/forks/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)
) {
          205|       name =
             |       ^
          206|         let
```

```nix
with (import ./. {});

(tree-sitter.grammars.overrideAttrs (oA: {
  inherit (darwin.apple_sdk.frameworks) Security;
  extraGrammars = {
    tree-sitter-promela = {
      url = "https://github.com/siraben/tree-sitter-promela";
      rev = "1c8ca7227e21eb51110a303ac6946ff49e3b5e81";
      date = "2021-11-19T19:52:32+01:00";
      path = "/nix/store/rbr2p57ic1kn0121ca6k0bh2r8svw066-tree-sitter-promela";
      sha256 = "sha256-4iwOTS7qafi4dzs6y3O1F6dVYfkuKOpCvGsG5Y6ZWgs=";
      fetchLFS = false;
      fetchSubmodules = false;
      deepClone = false;
      leaveDotGit = false;
    };
  };
}))
```
