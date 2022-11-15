From: "markusscherer" <markusscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam_mount: `/run/wrappers/bin` seems not to be in $PATH so `fusermount` fails
Date: Tue, 15 Nov 2022 20:14:11 +0000
Message-ID: <201368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201368
X-GitHub-Login: markusscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the `pam_mount` module to mount a directory encrypted with `gocryptfs` the mount fails with `mount failed: Operation not permitted`. This seems to be the case because `fusermount` is executed directly from the store (instead of `/run/wrappers/bin/fusermount`).

### Steps To Reproduce
1. Copy the file below in a `flake.nix` and run `nix build .`
```nix
{
  description = "Bug report for pam_mount";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-generators, ... }: {
    packages.x86_64-linux = {
      default = nixos-generators.nixosGenerate {
        system = "x86_64-linux";
        modules = [
          ({ config, pkgs, ... }: {
            environment.systemPackages = with pkgs; [ gocryptfs ];

            users.extraUsers.test = {
              home = "/home/test/";
              password = "test";
              isNormalUser = true;
            };

            security.pam.mount.enable = true;
            security.pam.mount.debugLevel = 2;
            security.pam.mount.extraVolumes = [''
              <volume user="test" fstype="fuse" options="nodev,nosuid,quiet"
              path="${pkgs.gocryptfs}/bin/gocryptfs#/home/test/enc/" mountpoint="/home/test/plain/" />
            ''];

            system.stateVersion = "22.11";
          })
        ];
        format = "vm";
      };
    };
  };
}
```
2. start the VM with `result/bin/run-nixos-vm`
3. log in as user `test` (password `test`)
4. execute
```shell
mkdir {plain,enc}
gocryptfs -init enc #give password 'test'
gocryptfs enc plain
echo a > plain/a
fusermount -u plain
```
5. log out
6. log in again
7. `ls plain` gives no directory contents

### Expected behavior
`/home/test/plain` should be mounted, there should be a file `a` inside.

### Additional context
There is a hacky solution:
By adding `''<path>${pkgs.util-linux}/bin:/run/wrappers/bin</path>''` to `security.pam.mount.extraVolumes` the example works.

`/run/wrappers/bin` could already be added in `nixos/modules/security/pam_mount.nix`.

### Notify maintainers
@davidak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201368
