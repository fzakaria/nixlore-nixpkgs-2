From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin is broken
Date: Tue, 19 Jul 2022 09:30:43 +0000
Message-ID: <181960.c1188822607@nixpkgs.nixlore.dev>
In-Reply-To: <181960@nixpkgs.nixlore.dev>
References: <181960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181960#issuecomment-1188822607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 19 Jul 2022, Stephan Sahm wrote:
> 
> Thank you @mortenpi for making the connection and thank you @ninjin for the general summary of the problem.
> 
> It would be really great if julia could patch the libraries from BinaryBuilder upon installation.
> As this is not yet the case, I still miss how to fix the dependencies on my system.
> 
> ## FHS
> I looked through the methods and it seems only the FHS works in general (which could be fine, still need to check). Interestingly, I came to this bug only after upgrading to nixos 22.05, and haven't encountered it before, because of another bug I needed to switch now from vscode-fhs to vscode. So apparently I just was in a FHS before and hence everything worked.

To me, FHS is always a hack and not a long-term solution (patching the upstream code and/or binary *is*). I know others have used FHS to get things working with Julia, but I have had no personal interest in looking into it so I am not much help.

> ## Patchelf
> While you @ninjin recommend to use patchelf in the other issue, I don't understand how this could be done. I am installing packages via Julia package manager, and definitely want to stick to this. Hence the only derivation which could be fixed is the `julia-bin` derivation itself.

You can trivially patch the interpreter of binaries brought in by the Julia package manager along the lines of what is described in the wiki link that I provided in the issue Morten referenced. It is an ugly one-off hack – but it works.

> How to fix `julia-bin` to use patchelf in order to fix the artifact binaries?

If someone understands Nix, Julia, and general *NIX the patch is fairly easy. Patch the Julia package manager to provide an override for non-static binaries upon install (also patch it to remove the overrides upon uninstall). Then patch the julia-bin derivation to apply the Julia package manager patch and re-build the Julia standard library and you are done. Estimating maybe 100 SLOC or so, but it requires a fair amount of insight into all three components I mentioned earlier to get right.

Now, if this is “business critical” to someone with money to burn, I could produce a patch as a matter of priority as a consultant. However, I lack cycles at the moment and thus – at least for me – things are on hold until I both have the time and feel like writing this code. If someone produces a draft for a patch, I would be happy to review it and give feedback.

It should also be noted that this is not a new breakage. *No* Julia derivation – binary or otherwise – has ever been able to work around the issue described here.
