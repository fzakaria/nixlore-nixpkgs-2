From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.7.3 -> 1.8.0
Date: Sun, 04 Sep 2022 21:37:25 +0000
Message-ID: <189656.c1236419743@nixpkgs.nixlore.dev>
In-Reply-To: <189656@nixpkgs.nixlore.dev>
References: <189656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189656#issuecomment-1236419743
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninjin I addressed your three points and pushed an updated version.

I agree with your analysis of the TLS certificate warnings and therefore, I'm removing the draft flag from this PR. I dug even deeper and figured out, that NixOS-provided certificates are probably OK, the issue is in how Julia detects their incompatibility. I [submitted the issue](https://github.com/JuliaLang/NetworkOptions.jl/issues/24), as requested in the warning.

With respect to the dynamic linker, I'm using [nix-ld](https://github.com/Mic92/nix-ld). Formerly, it was necessary to use it in order to have packages like Plots.jl work. It was because their binary artifacts needed libraries like qt and freetype from the host system. Nowadays, these are no longer necessary. My wrapper currently [looks this way](https://github.com/wentasah/nix-conf/blob/9981b24de36a320bbb344b795230e14f9ccae016/pkgs/julia-wrapper/default.nix). It only makes OpenGL libraries available for Makie.jl and similar. I was thinking about upstreaming the wrapper as a NixOS module. Do you know about some packages, which depend on host libraries (besides OpenGL/Vulkan) these days?
