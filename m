From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Sat, 12 Dec 2020 09:08:58 +0000
Message-ID: <105777.c743727511@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-743727511
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ztd -> zstd
\`lib -> lib

I'd flip the conditional, "you need at least 5.9 for zstd" is clearer in my head.

The zstd compressor should probably be given a higher level. ~10 is appropriate I think; that should still compress in under a second and doesn't impact decompression speed significantly.

Keep in mind that what you're now touching is NixOS. It uses the module system for combination/evaluation and you need to use `boot.kernelPackages.kernel` to get the boot kernel declared in the user's config module (or the default).
