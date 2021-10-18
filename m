From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr: add gowin arch
Date: Mon, 18 Oct 2021 19:51:05 +0000
Message-ID: <139370.c946111434@nixpkgs.nixlore.dev>
In-Reply-To: <139370@nixpkgs.nixlore.dev>
References: <139370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139370#issuecomment-946111434
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for taking so long to review this. (It simply slipped by the billion notifications I have.) I was actually curious in the past, and a little worried(!) about the potential complexity of adding Gowin support to the existing expression, but I'm happy to see it isn't actually that difficult.

---

That said, as Emily has noted, I wonder if at some point we want to think about re-designing the expression to become multiple expressions, each with their own device family enabled. There are two major benefits to this:

- It allows more build parallelism. Some architectures, such as Nexus, have fast bitstream file generation, but ecp5 and ice40 have extremely long compile times. The more architectures we add, the longer the build time is. (Admittedly, this could *also* be fixed in nextpnr itself to some degree, but I have no intention of becoming a serious CMake developer.)
- More importantly, **keeping everything working with a single expression has a major complexity burden**. If left unchecked, it will make updates to nextpnr over time much more difficult. e.g. imagine a situation where you have to update nextpnr, trellis, apicula, nexus etc all at once due to format or API changes. That significantly increases the scope for regressions or other flaws down the line, which is something we want to avoid. To be clear this isn't *untenable* (and I often group updates already), but it is something to keep in mind. The more surface area the package has, it impacts our ability to maintain it, is all I'm saying.
- Splitting the derivations would then allow more careful choices about support. For example, `apycula-nextpnr` and `ice40-nextpnr` might use two different versions of upstream nextpnr. While having diverging versions can be complex, this is actually sensible in some cases e.g. to mitigate regressions that arise between architectures, or if breaking changes happen that mean some architectures need to keep using older versions.

I actually think this stems, at least to some degree, from a set of choices in NextPNR's original design. Conceptually, nextpnr is really a generic collection of algorithms, which are then targeted at several discrete FPGA device families, each needing their own set of tools to process bitstreams for those algorithms to work. This current model is sort of like LLVM -- it contains all the targets it supports directly first class in the codebase itself. This also means nextpnr is familiar to existing FPGA tool developers. You have a PNR command for an architecture, it takes arguments, and spits out a bitstream. There is some advantage to the uniformity here.  But there are also some downsides that don't exist in other projects:

- Unlike LLVM, most of the FPGA FOSS efforts are "best effort" with a difficulty rating that is a "known unknown." There is a vast difference in the quality and pacing of tools for various families, based on a number of factors from device availability (amid an unprecedented semi shortage), as well as the devices themselves. In contrast, software compiler algorithms are robust and target well-understood architectures that have seen wide use for over 2 decades. The difference in supporting two FPGA families (say 7-Series and ECP5) is potentially much, much bigger than something like "ARM and RISC-V support" in a code generator. 
- As a result you see things like very different choices in tools and database designs. A very simple example is the fact Apycula is a python package, Trellis is a C++ toolchain, Nexus is a C++ toolchain *with a major difference in database design that is much faster*, and Xilinx support is an experimental one that uses the new "Interchange" backend format. Most of these frameworks had very different development constraints, and I consider this "design exploration" natural. But it means you now have this thing where half the tools are written in various languages and that has all sorts of consequences for packaging.
- Instead, a `libnextpnr.so` library might just expose known algorithms and let tool users do all the high level stuff, including providing command line tools. If you think of a dependency graph with two nodes for "trellis" and "nextpnr", this is essentially a reversal of the arrows in the dependency graph. A simple, but potentially profound change.

Splitting up the derivations is, in some ways, a realization of point #3 above: we instead have many packages with one common dependency instead of one package with many dependencies. And NextPNR seems like it will eventually solve this conundrum, or is at least exploring a solution, through the new "Interchange" backend which will allow generic device descriptions to drive the PNR algorithms. Then, improvements to nextpnr and improvements to the database are much less tightly coupled.

---

And now that you've read that, having thought it over, I think I am willing to **cautiously accept this PR**, even if it does increase the surface area of the nextpnr package. This is largely thanks to the fact the change itself is actually simple and very easy to maintain it seems, though we will need to watch the apicula package version now, too, and I'll have to remember to update it...
