From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-language-server provides its own GHC in a devshell
Date: Wed, 12 Apr 2023 14:25:51 +0000
Message-ID: <225895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225895
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

HLS brings its own GHC into a devshell. 
If I write HLS before custom ghc with packages in `buildInputs`, I'll get a GHC from HLS.

### Steps To Reproduce

Here's a flake with a demo

https://github.com/deemp/gists/blob/d6ec5c859dc6c3e979282fdc1b2bf595c671c239/hlsBringsGHC/flake.nix

### Expected behavior

HLS doesn't bring its GHC into a devshell. 

### Notify maintainers

@cdepillabout 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-38-generic, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(eyjafjallajokull): `"nixpkgs"`
 - nixpkgs: `/home/eyjafjallajokull/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225895
