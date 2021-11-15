From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Under QEMU 6.1 sway does not recognize virtio-gpu as a hardware renderer
Date: Mon, 15 Nov 2021 23:46:08 +0000
Message-ID: <144320.c969446889@nixpkgs.nixlore.dev>
In-Reply-To: <144320@nixpkgs.nixlore.dev>
References: <144320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144320#issuecomment-969446889
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry I didn't test this correctly. I unknowingly had software rendering enabled in my VM for the test I did yesterday. When I went to use it today performance really degradded, I didn't notice at first but it seems that it got worse over time. Curiously, I think I must have had software rendering enabled in the last week or so while I had reverted QEMU 6.0 and performance wasn't so bad. Or possibly sway ignores the software rendering flag if it has access to hardware rendering.

I have since tested sway hardware rendering with the `-device virtio-vga-gl` flag in QEMU 6.1, but it fails with the same error.

I also moved back to the 6.0 overlay and re-tested without the software rendering flag, and that works correctly.
