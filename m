From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Megasync builds but won't run, crashes
Date: Thu, 25 Feb 2021 21:54:59 +0000
Message-ID: <114414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114414
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Megasync builds fine with `nix-build -A megasync`, but running it fails with this very unhelpful SIGSEGV: 

```
jon@jon-laptop ~/C/nixpkgs (master)> ./result/bin/megasync --debug
Setting QT_SCREEN_SCALE_FACTORS= "eDP-1=1"
02/25-21:06:23.408473 140567078936896 INFO Device pixel ratio on 'eDP-1': 1,000000 [:-1]
02/25-21:06:23.428515 140567078936896 DBG  cURL version: 7.74.0 [net.cpp:199]
02/25-21:06:23.428517 140567078936896 DBG  SSL version: OpenSSL/1.1.1i [net.cpp:204]
02/25-21:06:23.428521 140567078936896 DBG  libz version: 1.2.11 [net.cpp:228]
02/25-21:06:23.428522 140567078936896 DBG  IPv6 enabled: 1 [net.cpp:247]
02/25-21:06:23.428526 140567078936896 DBG  Initializing OpenSSL locking callbacks [net.cpp:271]
02/25-21:06:23.428703 140567078936896 DBG  DNS servers: 192.168.86.1 [net.cpp:463]
02/25-21:06:23.430357 140567078936896 CRIT ***CRASH DETECTED: FLUSHING AND CLOSING***
Not setting scale factors. Using predefined QT_SCREEN_SCALE_FACTORS= eDP-1=1
jon@jon-laptop ~/C/nixpkgs (master) [SIGSEGV]> 
```

**To Reproduce**
Steps to reproduce the behavior:
1. Build megasync from nixpkgs
2. Run it with `./result/bin/megasync` or `./result/bin/megasync --debug`. 
3. Notice that it doesn't run, and you get this SIGSEGV error code. 

Alternatively, install it with nix-env -f . -A megasync, and notice that you get the same thing happening. Or, install it just with `nix-env -iA megasync`

**Expected behavior**
I expect Megasync to launch.

**Notify maintainers**
@jonringer  @michojel 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[nix-shell:~/Dokumentujo]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0, NixOS, 21.05.20210224.fdd622d (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-20.03.3324.929768261a3"`
 - channels(jon): `"home-manager, home-manager-sway, nixpkgs-21.05pre272330.a346c68411c"`
error: --- ParseError --------------------------------------------------------------------------------------- nix-instantiate
at: (1:1) in file: /nix/store/nsj019xgg595law7gzbvs2a5xbc7990s-env-manifest.nix

syntax error, unexpected end of file
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - megasync
# a list of nixos modules affected by the problem
module:
 - pkgs/applications/misc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114414
