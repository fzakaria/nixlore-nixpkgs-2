From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: increase the page size alignment on Aarch64 to support 64K pages
Date: Wed, 03 Jun 2020 15:47:42 +0000
Message-ID: <89317.c638283994@nixpkgs.nixlore.dev>
In-Reply-To: <89317@nixpkgs.nixlore.dev>
References: <89317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89317#issuecomment-638283994
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are basically 2 approaches for a long term fix in patchelf.
1. What's done in patchelf#80, which is adding some minimal alignment per architecture in patchelf. I don't think there is much work to do on that patch, it probably just needs to be rebased, but it seems fine.
2. Changing patchelf to just never decrease the alignment when relocating segments -- basically, if a segment has alignment 0x10000, don't pick a new alignment, just reuse the 0x10000. I *think* this would be a better solution, but not knowing about patchelf I don't know how involved this is.

(1) will still require changes to patchelf for each new architecture with page size != 4K. (2) is theoretically better IMO by just following whatever the toolchain generated.

Both of these options would fix the cross-compilation problem and the reproducibility problem.
