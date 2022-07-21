From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Thu, 21 Jul 2022 14:12:59 +0000
Message-ID: <181990.c1191537573@nixpkgs.nixlore.dev>
In-Reply-To: <181990@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#issuecomment-1191537573
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mostly expected the aarch64 issue but I managed to build x86_64-darwin so ofborg's failure is a bit odd
> 
> no idea where `error: unknown target CPU 'armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc'` is coming from
> 
> there is an `xcrun` error logged but that also logged in the build I did that succeeded

This error usually comes from building x86_64 binaries on aarch64-darwin, because the toolchain cannot build universal binaries.
