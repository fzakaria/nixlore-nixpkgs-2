From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard: `-post-stop` command not found if publicKey has "\n".
Date: Tue, 13 Apr 2021 09:59:50 +0000
Message-ID: <119312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119312
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If a `networking.wireguard.interfaces.<name>.peers.*.publicKey` has a linebreak (`\n`), then it will fail when building with the following
```
these derivations will be built:
  /nix/store/ff7hdmn8cgbmbv0fmg09w96h7dkzpydd-unit-script-wireguard-wg0-peer-SJPZRJOFI6yJ1XDnBQQDvki2WbyhkUfcc0dDsmA5zUk--x3d--post-stop.drv
  /nix/store/w6baq58s9dhv4nlnfpngn09ah7pqs6n0-unit-script-wireguard-wg0-peer-SJPZRJOFI6yJ1XDnBQQDvki2WbyhkUfcc0dDsmA5zUk--x3d--start.drv
  /nix/store/q4xwk8lgpzjsw3z48psfar4qmbw3v81g-unit-wireguard-wg0-peer-SJPZRJOFI6yJ1XDnBQQDvki2WbyhkUfcc0dDsmA5zUk-x3d-.service.drv
  /nix/store/2spjbz4n9ginj5jygl9xs954xcffrrzx-system-units.drv
  /nix/store/yaq9505gvxsiribdfx4aw177mg5dvqgs-etc.drv
  /nix/store/hbr686zx6jjsxa457w1aak0l871i232s-nixos-system-srgate-21.05pre-git.drv
  /nix/store/jxnmqxn85w7dhfq8nrlhgbwiaxigxb53-required-secrets.drv
  /nix/store/q9ah2y80vk9ars5b4prn3xhlxmm3ddym-deploy-srgate.drv
building '/nix/store/ff7hdmn8cgbmbv0fmg09w96h7dkzpydd-unit-script-wireguard-wg0-peer-SJPZRJOFI6yJ1XDnBQQDvki2WbyhkUfcc0dDsmA5zUk--x3d--post-stop.drv'...
building '/nix/store/w6baq58s9dhv4nlnfpngn09ah7pqs6n0-unit-script-wireguard-wg0-peer-SJPZRJOFI6yJ1XDnBQQDvki2WbyhkUfcc0dDsmA5zUk--x3d--start.drv'...
/build/.attr-0: line 2: -post-stop: command not found
builder for '/nix/store/ff7hdmn8cgbmbv0fmg09w96h7dkzpydd-unit-script-wireguard-wg0-peer-SJPZRJOFI6yJ1XDnBQQDvki2WbyhkUfcc0dDsmA5zUk--x3d--post-stop.drv' failed with exit code 127
cannot build derivation '/nix/store/q4xwk8lgpzjsw3z48psfar4qmbw3v81g-unit-wireguard-wg0-peer-SJPZRJOFI6yJ1XDnBQQDvki2WbyhkUfcc0dDsmA5zUk-x3d-.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2spjbz4n9ginj5jygl9xs954xcffrrzx-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yaq9505gvxsiribdfx4aw177mg5dvqgs-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hbr686zx6jjsxa457w1aak0l871i232s-nixos-system-srgate-21.05pre-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q9ah2y80vk9ars5b4prn3xhlxmm3ddym-deploy-srgate.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q9ah2y80vk9ars5b4prn3xhlxmm3ddym-deploy-srgate.drv' failed
```
**To Reproduce**
Use something like `publicKey = (builtins.readFile wg.srtoffee.pub);`

**Expected behavior**
Somewhat expect it to remove suffix "\n", but not entirely sure if this should be fixed.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

Fixed by doing `publicKey = (lib.removeSuffix "\n" (builtins.readFile wg.srtoffee.pub));`

**Notify maintainers**

Hope it is OK I tag you, just to have a discussion about it:

@elseym @ericsagnes @Mic92 @zx2c4 @globin @ma27 @xwvvvvwx

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119312
