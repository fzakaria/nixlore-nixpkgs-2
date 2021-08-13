From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.6.0 -> 3.9.0
Date: Fri, 13 Aug 2021 03:38:29 +0000
Message-ID: <131979.c898168625@nixpkgs.nixlore.dev>
In-Reply-To: <131979@nixpkgs.nixlore.dev>
References: <131979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131979#issuecomment-898168625
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t0yv0 above error we encountered when using nix-shell using below shell.nix we couldn't replicate the issue running directly under NixOS 21.05 stable
```
{ pkgs ? import <nixpkgs> {} }:
let
  infraDevWorkspaceEnv = pkgs.poetry2nix.mkPoetryEnv {
    projectDir = ./.;
    python = pkgs.python39;
    overrides = pkgs.poetry2nix.overrides.withDefaults (
      self: super: {
        arpeggio = super.arpeggio.overridePythonAttrs (
          old: {
            buildInputs = (old.buildInputs or [ ]) ++ [ self.pytest-runner ];
          }
        );
	    }
    );
    editablePackageSources = {
      infraDevWorkspace = ./.;
    };
  };
in
pkgs.mkShell {
  buildInputs = [ infraDevWorkspaceEnv pkgs.python39Packages.pip ];
}
```
