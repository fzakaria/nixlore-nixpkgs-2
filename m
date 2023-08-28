From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: quarto for darwin
Date: Mon, 28 Aug 2023 11:57:54 +0000
Message-ID: <251957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251957
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE 2023-08-29: The problems are now solved and now quarto builds for x86_64-linux and x86_64-darwin (https://github.com/NixOS/nixpkgs/issues/251957#issuecomment-1696993355)

quarto is currently available for "x86_64-linux" only. I tried to edit the `default.nix` file found [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/quarto/default.nix) to make it work on macOS on my nixpkgs fork. I simply changed the download link to download the macOS binary and the platform on line 74 to "x86_64-darwin" and tried building it but that doesn't seem to work. The building process fails with:

```
error: builder for '/nix/store/qij4mc9nczy04hk8nr99fipcp1wq479d-quarto-1.2.475.drv' failed with exit code 1;
       last 10 log lines:
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeSignature'
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements-1'
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements'
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeSignature'
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements-1'
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements'
       > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
       > unpacker produced multiple directories
       For full logs, run 'nix log /nix/store/qij4mc9nczy04hk8nr99fipcp1wq479d-quarto-1.2.475.drv'.
error: 1 dependencies of derivation '/nix/store/inclgcmqnvdhwhpya91nfvp0nr2v1f8b-nix-shell.drv' failed to build
```

Here's my attempt: [link to my fork](https://github.com/b-rodrigues/nixpkgs/blob/bfc4fa2aaf5078c3ae01facaa8c60e38e2a3f257/pkgs/development/libraries/quarto/default.nix). Being a beginner with Nix, I'm asking here for help :smile: But this seems to be related to `tar` that might work differently on macOS than on Linux? When decompressing the archive manually I do see the /bin and /share folders that are then copied during installPhase though.

I'm trying this on a hackintosh VM, as I don't own a Mac, but think it would be good if Quarto would be also available for macOS on nixpkgs.

**Metadata**

* homepage URL: https://quarto.org/
* source URL: https://github.com/quarto-dev/quarto-cli
* license: gpl2+ 
* platforms: linux, darwin

pinging package maintainers

@MrTarantoga @minijackson 

fyi: @jbedo @kupac @philipp-baumann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251957
