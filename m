From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab fails to install, giving a collision error
Date: Tue, 16 Nov 2021 20:49:52 +0000
Message-ID: <146277.c970667142@nixpkgs.nixlore.dev>
In-Reply-To: <146277@nixpkgs.nixlore.dev>
References: <146277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146277#issuecomment-970667142
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in master by https://github.com/NixOS/nixpkgs/pull/146151. and should hit unstable shortly. Can you confirm?
```
with import (builtins.fetchGit {
  # Descriptive name to make the store path easier to identify
  name = "nixos-unstable";
  url = "https://github.com/nixos/nixpkgs/";
  ref = "refs/heads/master";
  allRefs = true;  # not sure why this is necessary
  rev = "ee850ef00446a6b5d09812f9f5e981641d904ace"; # https://github.com/NixOS/nixpkgs/pull/146151
}) {};
let
  pythonEnv = python38.withPackages (ps: [
    ps.jupyterlab
  ]);
in mkShell {
  packages = [
    pythonEnv
  ];
}
```
