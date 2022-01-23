From: "darbsh" <darbsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkan-tools errors on installation with an assertion error from vulkan-headers
Date: Sun, 23 Jan 2022 07:05:57 +0000
Message-ID: <156272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156272
X-GitHub-Login: darbsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vulkan-tools fails with an assertion error from vulkan-headers 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the nixos-unstable-small channel
2. Run `# nix-shell -p vulkan-tools --show-trace`

### Expected behavior
vulkan-tools being installed


### Screenshots
    # nix-shell -p vulkan-tools --show-trace
    error: assertion '(version == (vulkan-headers).version)' failed

       at /nix/store/cqbcz8k1wq604f8b8nc8khamyh2cl6dl-nixos-22.05pre348006.aec48ffcb12/nixos/pkgs/tools/graphics/vulkan-tools/default.nix:11:10:

           10|   # the rest of nixpkgs.
           11|   src = (assert version == vulkan-headers.version;
             |          ^
           12|     fetchFromGitHub {

       … while evaluating the attribute 'src' of the derivation 'vulkan-tools-1.2.189.1'

       at /nix/store/cqbcz8k1wq604f8b8nc8khamyh2cl6dl-nixos-22.05pre348006.aec48ffcb12/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'shell'

       at /nix/store/cqbcz8k1wq604f8b8nc8khamyh2cl6dl-nixos-22.05pre348006.aec48ffcb12/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let    
  



### Notify maintainers
@SuperSandro2000 @Ralith 


### Metadata


```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.16, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre348006.aec48ffcb12"`
 - channels(darb): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156272
