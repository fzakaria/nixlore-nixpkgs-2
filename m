From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildFHSEnvChroot` problem: can't create `usr/share/doc`
Date: Thu, 23 Mar 2023 16:24:07 +0000
Message-ID: <222754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222754
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building a chrooted FHS for a package, I can't create `usr/share/doc`.

### Steps To Reproduce
Use this flake:
```nix
{
  outputs = {nixpkgs, ...} @ inputs:
    with inputs; let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      packages.${system}.default = pkgs.buildFHSUserEnv {
        name = "test";
        extraBuildCommands = ''
          mkdir -p usr/share/doc
        '';
      };
    };
}
```
Run `nix build -L`

### Expected behavior
I should be able to create that directory.

### Additional context
I'm unpacking a `.deb` file that contains that folder. Unpacking fails due to this problem.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7-200.fc37.x86_64, Fedora Linux, 37.20230322.0 (Silverblue), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(yajo): `"nixpkgs"`
 - nixpkgs: `/var/home/yajo/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222754
