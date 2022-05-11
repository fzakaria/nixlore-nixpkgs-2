From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 17:24:52 +0000
Message-ID: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# makeBinaryWrapper: Variable expansion at runtime

Right now, several packages (typically desktop GUI applications) that are wrapped with makeWrapper (shell version) depend on variable expansion at runtime (as opposed to build time) happening in the bash wrappers. This is currently not possible to do using the existing implementation of binary wrappers.

https://github.com/NixOS/nixpkgs/blob/64ab981b0198f559d3b6affd68a73ae1ae2f2061/pkgs/applications/networking/browsers/chromium/default.nix#L183-L185

Above you can see an example of such an application (chromium) being wrapped in a way which currently can't be migrated to using binary wrappers.

### `wordexp.h`
wordexp.h (https://man7.org/linux/man-pages/man3/wordexp.3.html) seems like it could enable this for binary wrappers as well. Below you can see an example using the string from the chromium bash wrapper.
```c
#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>
#include <wordexp.h>

int main(int argc, char **argv) {
    putenv("NIXOS_OZONE_WL=1");
    putenv("WAYLAND_DISPLAY=1");
    
    const char *str = "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}";
    wordexp_t p;
    int err = wordexp(str, &p, 0);
    if (err) {
        printf("wordexp failed with error code %i\n", err);
        return err;
    }

    printf("p.offset = %i\np.we_wordc = %i\n", p.we_offs, p.we_wordc);
    for (int i = 0; i < p.we_wordc; i++) {
        printf("p.we_wordv[%i] = \"%s\"\n", i, p.we_wordv[i]);
    }
}
```
### stdout
```
p.offset = 0
p.we_wordc = 3
p.we_wordv[0] = ""
p.we_wordv[1] = "--enable-features=UseOzonePlatform"
p.we_wordv[2] = "--ozone-platform=wayland"
```
It seems like wordexp will split words into seperate entries in the output array. Note that several characters are unsupported (like newlines) in the string passed to wordexp. It will cause wordexp to return an error code; so wordexp is likely not something that can/should be used as a default for --set, --set-default, --add-flags, etc.

Thanks to @thiagokokada for the suggestion of using wordexp.h.

Related:
- https://github.com/NixOS/nixpkgs/pull/124556
- https://github.com/NixOS/nixpkgs/pull/164163
- https://github.com/NixOS/nixpkgs/pull/172320
- https://github.com/NixOS/nixpkgs/pull/172366

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172583
