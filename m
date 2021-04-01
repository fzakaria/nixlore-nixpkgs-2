From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 17:43:35 +0000
Message-ID: <118269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add more FUSE packages on Darwin.

##### FUSE packages [formerly maintained by Homebrew](https://grep.app/search?q=%22requires%20fuse%22&filter[repo][0]=Homebrew/homebrew-core), ordered by [popularity](https://formulae.brew.sh/analytics/install-on-request/365d/)
- [x] ntfs-3g: Merged in #117132
- [x] sshfs: PR in #117217
- [ ] ex4fuse
- [x] ifuse: insufficient testing, need an idevice (perhaps unreliable with newer versions of iOS?)
- [x] s3fs: Merged in #116958
- [ ] ext2fuse
- [x] bindfs: Merged in #116958
- [x] gitfs
- [x] gcsfuse: Already builds on nixpkgs
- [x] encfs
- [x] dislocker: Some patching needed, upstream PR in Aorimn/dislocker#246
- [ ] goofys
- [x] gocryptfs: Already builds on nixpkgs
- [ ] simple-mtpfs
- [ ] xmount
- [ ] tup
- [x] curlftpfs
- [x] cryfs: Some patching needed, upstream PR in cryfs/cryfs#378
- [ ] fuse-zip
- [x] archivemount
- [x] btfs
- [x] squashfuse
- [x] securefs
- [x] avfs
- [ ] s3ql: Only supports libfuse 3.x
- [x] afuse
- [x] s3backer
- [x] mp3fs
- [x] wdfs
- [ ] rofs-filtered

##### Others
- [x] acd-cli: Insufficient testing, need an online account
- [x] afflib
- [ ] libnbd: Currently not compatible with Darwin
- [ ] seafile-shared
- [ ] catfs
- [ ] erofs: Depends on libuuid (util-linux), [which actually builds](https://github.com/Homebrew/homebrew-core/blob/2b5155470ccc9bcb7813104476b6dbcad85799ab/Formula/util-linux.rb) on Darwin. Working on a PR.
- [ ] rewritefs
- [ ] cromfs
- [ ] hpe-ltfs: Also depends on libuuid
- [x] 9pfs
- [x] aefs: needs patching, PR opened in edolstra/aefs#1
- [ ] afpfs-ng: depends on the `attr` package, which doesn't build with the current macOS SDK version on Nixpkgs
- [x] android-file-transfer: was also missing wrapQtApps
- [ ] apfs-fuse
- [ ] blobfuse: depends on libuuid
- [x] boxfs: insufficient testing, need online account
- [ ] chunkfs: not portable
- [ ] ciopfs: depends on the `attr` package
- [x] darling-dmg
- [ ] disorderfs: depends on the `attr` package
- [ ] djmount
- [x] exfat
- [ ] fuse-7z-ng
- [ ] fuseiso: not portable
- [x] httpfs2
- [x] hubicfuse
- [x] jmtpfs: insufficient testing, need Android device
- [ ] lizardfs: currently marked as broken
- [ ] mergerfs: depends on the `attr` package
- [x] moosefs: insufficient testing, need non-trivial configuration
- [ ] rar2fs
- [x] romdirfs: insufficient testing, need PlayStation2 images
- [ ] smbnetfs: need to fix samba first
- [x] svnfs
- [x] tmsu: removed libfuse dependency because it relies on go-fuse instead
- [ ] vmfs-tools: depends on libuuid
- [ ] wiimms-iso-tools: need gcc4, which is broken on darwin
- [ ] xtreemfs: depends on the `attr` package
- [ ] zkfuse
- [ ] cryptometer
- [ ] lkl
- [ ] veracrypt
- [ ] ocamlfuse
- [ ] google-drivce-ocalfuse
- [ ] orifs: currently marked as broken

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118269
base-commit: 4f286b947a8b4a08ed5cce99b2023069f60ce7f3
