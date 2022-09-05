From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.7.3 -> 1.8.0
Date: Mon, 05 Sep 2022 06:39:35 +0000
Message-ID: <189656.c1236593391@nixpkgs.nixlore.dev>
In-Reply-To: <189656@nixpkgs.nixlore.dev>
References: <189656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189656#issuecomment-1236593391
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 04 Sep 2022, Michal Sojka wrote:
> 
> @ninjin I addressed your three points and pushed an updated version.
> 
> I agree with your analysis of the TLS certificate warnings and therefore, I'm removing the draft flag from this PR. I dug even deeper and figured out, that NixOS-provided certificates are probably OK, the issue is in how Julia detects their incompatibility. I [submitted the issue](https://github.com/JuliaLang/NetworkOptions.jl/issues/24), as requested in the warning.

Thanks, looks good to me! Only minor comment I would have is that you could remove “# Run tests in parallel” as it is kind of obvious from the name of the variable what it does. Other than that, I think this looks good to merge.

Thank you for creating that upstream NetworkOptions.jl issue, I have subscribed to it.

> With respect to the dynamic linker, I'm using [nix-ld](https://github.com/Mic92/nix-ld). Formerly, it was necessary to use it in order to have packages like Plots.jl work. It was because their binary artifacts needed libraries like qt and freetype from the host system. Nowadays, these are no longer necessary. My wrapper currently [looks this way](https://github.com/wentasah/nix-conf/blob/9981b24de36a320bbb344b795230e14f9ccae016/pkgs/julia-wrapper/default.nix). It only makes OpenGL libraries available for Makie.jl and similar. I was thinking about upstreaming the wrapper as a NixOS module. Do you know about some packages, which depend on host libraries (besides OpenGL/Vulkan) these days?

I have very limited experience with wrappers as it feels like “not the right way” (tm) for at least the issues I have encountered with binary artifacts and Julia. Rather, after discussing with several of the people responsible for Julia packaging and members of the Nix community I think that what we ideally need to do is patch Pkg.jl along the lines of what rustup does and rebuild the Julia standard library. I have code working for the latter, but have not had the time/motivation to work on the latter for over a year. Not sure if this would work with OpenGL/Vulkan since I a do not know how they are packaged for Julia, but it should resolve pretty much every binary artifact out there as they are statically compiled and only need to have their interpreter fixed.

In terms of what the interpreter patching would look like, it is fairly simple [1]. What is tricky is how to cleanly do this upon installation and preferably with overlays (was that the correct term?) so that we do not alter the binary artifacts managed by Pkg.jl and break their hashes. It is probably something that can be done in a few days if you know what you are doing.

[1]: https://git.sr.ht/~ninjin/julia-nix/commit/1980696738dcca0963de0423c966f4ae8c13432a
