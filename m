From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allegro5 applications don't work on non-NixOS
Date: Sat, 05 Nov 2022 19:59:54 +0000
Message-ID: <199757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199757
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Applications using liballegro5 built with Nix-installed libraries don't work on non-NixOS systems.

### Steps To Reproduce
Compile this program on Non-NixOS system but using Nix-installed allegro5 libraries:
```C
#include <allegro5/allegro5.h>
#include <allegro5/allegro_font.h>
#include <unistd.h>

int main (int argc, char **argv) {

  al_init();

  void *display = al_create_display(800, 600);

  sleep(2);

  al_destroy_display(display);
  
  return 0;
}

```
### Expected behavior
A window appears for 2 seconds, then closes.

### Actual behavior
There is no window, and in gdb the display is NULL.

### Additional context
Works with apt-installed libraries on Kubuntu 22.04.

Flake to help recreate the problem:
```nix
{
  description = "Example showing how allegro5 doesn't work on non NixOS";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system}; in
      {
        
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            gcc
            allegro5
            clang-tools_14
          ];
        };
        
      });

}

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199757
