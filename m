From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pngtools: packaging request
Date: Fri, 22 Apr 2022 16:58:28 +0000
Message-ID: <169825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169825
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

pngtools is “a series of handy PNG tools”:

 - [`pnginfo`](https://manpages.debian.org/jessie/pngtools/pnginfo.1.en.html): displays interesting information about a PNG file
 - [`pngcp`](https://manpages.debian.org/jessie/pngtools/pngcp.1.en.html): create a new PNG file, having changed some attributes
 - [`pngchunks`](https://manpages.debian.org/jessie/pngtools/pngchunks.1.en.html): print information embedded into a PNG file
 - [`pngchunkdesc`](https://manpages.debian.org/jessie/pngtools/pngchunkdesc.1.en.html): decode information embedded into a PNG chunk name

**Metadata**

* homepage URL: https://github.com/mikalstill/pngtools
* source URL: https://github.com/mikalstill/pngtools
* license: GPL-2.0
* platforms: linux (I don’t know enough about other platforms to evaluate them.)

**Context**

This is [packaged](https://tracker.debian.org/pkg/pngtools) in Debian and I missed it when switching to NixOS. From briefly exploring it looks like the derivation should be simple—

```nix
stdenv.mkDerivation {
  pname = "pngtools";
  version = /* Not sure what to do here */;
  src = fetchFromGitHub { /* … */ };
  buildInputs = [ pkgs.libpng12 ];
}
```

—but I’m still too new to Nix to know how to do this correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169825
