From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: image builds (post #91084) fail when multiple are run at once
Date: Mon, 02 Nov 2020 16:26:38 +0000
Message-ID: <102494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102494
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After #91084, if I try to build multiple layered images at once all but one fails with:
```
Traceback (most recent call last):                                                                                                          
  File "/nix/store/5jd17m4yj0hqrl0ws0snjng8dy18jxhn-stream", line 304, in <module>                                                          
    main()                                                                                                                                  
  File "/nix/store/5jd17m4yj0hqrl0ws0snjng8dy18jxhn-stream", line 253, in main                                                              
    info = add_layer_dir(tar, store_layer, mtime=mtime)                                                                                     
  File "/nix/store/5jd17m4yj0hqrl0ws0snjng8dy18jxhn-stream", line 179, in add_layer_dir                                                     
    tar.addfile(layer_tarinfo, read)                                                                                                        
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/tarfile.py", line 1997, in addfile                          
    copyfileobj(fileobj, self.fileobj, tarinfo.size, bufsize=bufsize)                                                                       
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/tarfile.py", line 249, in copyfileobj                       
    raise exception("unexpected end of data")                                                                                               
OSError: unexpected end of data  
```
Note that this is *different* than #75888, which was reported before #91084 and which I was never able to reproduce.

**To Reproduce**

Build multiple images with `buildLayeredImage` simultaneously on the same machine

**Notify maintainers**

@flokli @purcell @grahamc

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15-ck1, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(grfn): `"home-manager, nixpkgs-unstable-20.09pre229671.9d0c3ffe678"`
 - channels(root): `"nixos-20.03.2425.9a3e34ae601, nixos-hardware, nixpkgs-20.09pre232709.d13d819b894"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- dockerTools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102494
