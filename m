From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc should be patched to look for /etc/protocols in /nix/store
Date: Tue, 25 May 2021 17:15:20 +0000
Message-ID: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Certain functions in glibc look for files present in **/etc** such as [getprotobyname](https://ftp.gnu.org/old-gnu/Manuals/glibc-2.2.3/html_node/libc_313.html) which reads `/etc/protocols`.
If you are using Nix over a Linux installation, this file may not be present, and therefore it will cause errors.

Nix should strive to be as reproducible and hermetic as possible.
Rather than looking for the files at **/etc**, _glibc_ should be patched to look for these files in the _/nix/store_; very similar to how Nix does LOCAL_ARCHIVE.

Right now the guidance is to use **libredirect** (https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats#Test_cannot_access_.2Fetc.2Fprotocols.2C_.2Fetc.2Fservices_or_expects_a_special_.2Fetc.2Fpasswd_when_building_in_sandbox) which seems unfortunate and annoying to users.

Useful links:
https://github.com/bminor/glibc/blob/595c22ecd8e87a27fd19270ed30fdbae9ad25426/resolv/netdb.h#L47


**Notify maintainers**
I did not see any explicit maintainers, so tagged a few from the history of the file.

@thefloweringash 
@Mic92 
@vcunat
@edolstra 
@ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124401
