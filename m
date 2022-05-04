From: "daristo" <daristo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Wed, 04 May 2022 14:28:58 +0000
Message-ID: <137232.c1117384076@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1117384076
X-GitHub-Login: daristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know this is old, but see if this will help: https://github.com/NixOS/nixpkgs/pull/170655. At least for me everything seems to work correctly. I have `brave` overridden thus (for cmdline args):
> ```nix
> brave.override {
>   commandLineArgs = ''
>     --use-gl=desktop \
>     --ignore-gpu-blocklist \
>     --enable-gpu-rasterization \
>     --enable-zero-copy
>   '';
> }
> ```
> It _might_ also help for Vulkan (just override `vulkanSupport` to `true`), but it seems to break video acceleration then (maybe there's another magic incantation to fix it, but didn't yet find it).

The original issue might be a bit dated, but the issue is now still prevalent :).
