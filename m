From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Thu, 02 Nov 2023 18:18:56 +0000
Message-ID: <249947.c1791295464@nixpkgs.nixlore.dev>
In-Reply-To: <249947@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#issuecomment-1791295464
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO, on x86_64, it would likely be better to disable all OCIO_USE_* SIMD options not available in the base x86_64-v1 we're still aiming for until systems/architecture: bump default architecture to x86-64-v2  #202526 or another PR bumps it to something newer. According to https://en.wikipedia.org/wiki/X86-64#Microarchitecture_levels, of the available SIMD options, v1 should only guarantee SSE2.

OpenColorIO checks which extensions are supported by the CPU at runtime, so it should actually be fine to enable all of them. The interface for that is defined in https://github.com/AcademySoftwareFoundation/OpenColorIO/blob/main/src/OpenColorIO/CPUInfo.h.
