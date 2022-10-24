From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.deldir fails to build on Darwin
Date: Mon, 24 Oct 2022 00:51:51 +0000
Message-ID: <196940.c1288258708@nixpkgs.nixlore.dev>
In-Reply-To: <196940@nixpkgs.nixlore.dev>
References: <196940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196940#issuecomment-1288258708
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> :b pkgs.writeScript "file_r.nix" ("{rPackages, stdenv}: stdenv.mkDerivation { name = ''all''; buildInputs = [\n" + builtins.concatStringsSep " " (builtins.map (e: "rPackages.${e}\n") (builtins.attrNames rPackages)) + "];}")

This derivation produced the following outputs:
  out -> /nix/store/g28idx91b0hmlaz6z6403qh4gqjxr9k6-file_r.nix
[1 built]
$ cp /nix/store/g28idx91b0hmlaz6z6403qh4gqjxr9k6-file_r.nix all_r_packages.nix.txt
```
[all_r_packages.nix.txt](https://github.com/NixOS/nixpkgs/files/9847989/all_r_packages.nix.txt)
I removed `rPackages.buildRPackage` since it is not a packages.

with the numbers of packages and my disk space I think it won't fit in my disk. Can ofBorg build all those ? if no I will try to do by batch.
