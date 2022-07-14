From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Thu, 14 Jul 2022 22:55:18 +0000
Message-ID: <140792.c1184968970@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-1184968970
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some exploration with adding an overlay containing a subset of derivations, with squashfs and ext4.

Conclusion so far: a non-stored squashfs is a viable replacement for a stored ext4 image in the gitlab test, but not quite as efficient as what could be achieved by patching `mkfs.ext4 -d`.

Squashfs work in #181537. 

Findings
 - a last-minute squashfs is feasible. Costs ~6s on my system for a 2G+ gitlab image with many `.rb` files
 - an overlay with an image containing only the gitlab packages is 40% slower than an image containing the entire store
 - `ext4` has an option to load a directory into a filesystem image without virtualisation, but it doesn't support the selection of individual paths like `gensquashfs` and archivers do
 - `squashfs` has flags that optimize not just image creation but runtime performance. Compression gave a 25% slowdown.
 - a `squashfs` image containing the whole system `toplevel` seems to be equally fast as squashing only the gitlab packages
 - simulating an ext4 construction with `mkfs.ext4 -d ./copied-paths` (ie not counting the copying of paths to work around the missing optimization in `mkfs.ext4 -d`) seems 4× slower than `mksquashfs` 6s -> 23s. This is still ~100s faster than the overlay approach, or 25%. Only 8% slower than a saved ext4 image.

Open questions:
- How about a complete squashfs image with all store paths? The ext4 numbers suggest that savings are possible.
- How do these performance numbers hold up on the hardware of ofborg and hydra.nixos.org, or contributors' hardware? I think I'm willing to make assumptions though, as long as a typical contributor laptop benefits from the change.
- How does all of this compare to possible performance optimizations in the 9p kernel module?
- How does squashfs perform without an overlay? An optimization that applies when `writableStore = false`.

My data and some notes:

ext4 store image (this PR baseline)
277 seconds as reported by the test driver
\+ ? seconds to build the image

9p host store + reversed overlay (ineffective) (probably close to baseline before this PR)
1198 seconds as reported by the test driver

9p host store + squashfs overlay
524 seconds as reported by the test driver
\+ ? seconds to build the image

9p host store + uncompressed squashfs overlay
416 seconds as reported by the test driver
\+ 6 seconds to build the image

9p host store + erofs overlay (default options)
386 seconds as reported by the test driver
\+ 5 seconds to build the image

erofs (writableStore = false)
241 seconds as reported by the test driver
\+ 7 seconds to build the image

9p host store + ext4 overlay
393 seconds as reported by the test driver
\+ 23 seconds to build the image, excluding `cp -r storepaths .`

9p host store + uncompressed squashfs overlay with entire `toplevel` in the squashfs
410s including 5s for building the image

Hardware:

AMD Ryzen 9 3900 12-Core
ssd: SAMSUNG MZQLB1T9HAJR-00007
host store: btrfs
