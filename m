From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimdot not displaying graph on darwin
Date: Wed, 09 Feb 2022 09:24:17 +0000
Message-ID: <158764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158764
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using vimdot only vim starts, there is no graphical viewer of the graph

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get a mac monterey
2. nix-env -iA nixpkgs.graphviz
3. vimdot

### Expected behavior
When performing the third step I expect two things, firstly vim to start, and secondly a gui window to show me the graph

### Screenshots
![vimdot](https://user-images.githubusercontent.com/1679039/153164402-9cab4409-de15-4e8d-aba0-9c6f64b60f2f.png)

### Additional context
```
henningphan@mackan:~$ dot -Txlib noname.gv
Format: "xlib" not recognized. Use one of: bmp canon cmap cmapx cmapx_np dot dot_json eps fig gd gd2 gif gv imap imap_np ismap jpe jpeg jpg json json0 mp pdf pic plain plain-ext png pov ps ps2 svg svgz tga tif tiff tk vdx vml vmlz vrml wbmp webp xdot xdot1.2 xdot1.4 xdot_json
henningphan@mackan:~$
```

checking the script vimdot it runs dot with an xlib flag and that seems to fail, and thats where my knowledge ends.

### Notify maintainers
@bjornfor @7c6f434c 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/1vf7mgrsymraipkqf0pf1m0629lzxdkc-nix-info
  /nix/store/rqv2pkd4pj3c5r0154bl066j55g2xj6z-DarwinTools-1
copying path '/nix/store/rqv2pkd4pj3c5r0154bl066j55g2xj6z-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/1vf7mgrsymraipkqf0pf1m0629lzxdkc-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(henningphan): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158764
