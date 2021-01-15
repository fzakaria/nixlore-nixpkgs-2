From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Fri, 15 Jan 2021 06:50:31 +0000
Message-ID: <105709.c760692114@nixpkgs.nixlore.dev>
In-Reply-To: <105709@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#issuecomment-760692114
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but these patches were done without my oversight or review as the primary maintainer of yosys, symbiyosys, and most of the FPGA EDA flow in Nixpkgs. And they'll need to be reworked a little, I'm afraid. The blame for this largely lies with me, since I've not been around all December... But in particular, the plugin management by copying into `$out` during `postInstall` completely conflicts with a patch I wrote this week to support Yosys plugins in Nix, and it's not done correctly because it implies excessive rebuilds (rebuilding and retesting yosys just to capture some symlinks is very poor form and requires more CI resources, while a simple patch to yosys can fix this trivially.)

I also have other (minor) concerns with the quality of this patch but more broadly I am also not convinced of much of its actual utility. You claim this is to make us competitive with conda, but competitive *to who*? In particular, I am pretty familiar with and a user of the FOSS FPGA ecosystem, and my understanding is that XRay is exceedingly unstable and still a research effort. I'm not convinced we should add it right now when everything is rapidly changing. I have previously, and still do, express a strong dislike in using Nixpkgs as a playground for research software. In a similar vein, I also recently considered (and rejected) the idea of adding support for Lattice Nexus and Gowin FPGAs to `nextpnr`; they're simply too unstable and the maintenance burden of including them at the moment is high when they're still undergoing so much change. (In fact I am probably going to *remove* some packages too that I included in error, in that same vein e.g. `mcy`, which is still in flux and quite research-y, though I personally get use from it.) Especially considering XRay seems to have a way higher burden of support with these dozen+ packages, I want to be sure it's actually something that's going to stick around and be usable before committing to it.

More generally, I want the EDA/FPGA support in Nixpkgs to be high quality and rigorously tested, offering well supported and well tread options. In order to do this it means you need to offer a coherent set of tools that are packaged well together, of an expected level of quality. These tools are complicated and have large-ish dependency chains so errors are unavoidable but generally I find people test this stuff much less than you'd expect when updating or changing internals (e.g. see 9b43cf3a008b3a467f080d61365f037ad81807d0 which fixed a symbiyosys regression that was quite obvious.) As a result, I'm hesitant to accept "big" additions to the surface area of the packages. Another example: I've recently considered adding a big amount of ASIC tooling, but the packaging requirements have held it back. I want to maintain high quality packages.

Even then, this is still difficult to do today, and this set of changes doesn't make it easier. It already often takes me several hours to do full updates of all the EDA tools once every few weeks and test everything a bit. This adds something like ten packages to keep track of, and a good example of why this is (and the kind of change I would reject) is the override of `yosys` in `symbiflow-yosys`, because:

 - It's completely unclear on how to test and use any of it. This is one of the big things: it's easy for me to grab tons of designs for ECP5, Lattice, Yosys, formal work, and test things. How do I test any of this, and how will I be sure it works later on?
 - Now you're shipping two copies of yosys to users. Don't do this unless it's impossible to avoid; your users and bug reports will thank you. The version you're using in `symbiflow-yosys` is `0.9+2406`, which is almost 1,500 commits behind the `yosys` expression today. This is a huge delta and will lead to poor user experience when people expect e.g. bugs to be fixed or backends to be implemented. Nix allows us to do this, but that doesn't mean it's always good.
 - Now when I update `yosys` I have to go and magically remember to change this override. That's bad! It's action at a distance and can cause subtle build changes or even eval failures. `yosys` has proven a decidedly delicate formula to maintain and it has an ever-growing build expression as its feature list grows. It should not be duplicated across the tree unless absolutely necessary.
 - Even if all _that_ was fixed, it still provides a whole new set of packages to test and debug! This is not to be taken lightly in any case.
 - And this is all to support an extremely niche set of tools that I'm not convinced are fully working/reliable for end-users, just yet, in the same manner as the ECP5 and iCE40 tools. ECP5 and iCE40 have the advantage that they are mostly very, very easy to support (nextpnr is the bigger hassle.)

Finally, independently of all that, an important reason:

- I'm not sure you'll be maintaining them. I'm not saying this to sound mean, but because it's born out of my own lived experience, that most people don't stick around very long. I would actually bet money on the fact, should I leave these packages here, I'll be the only person maintaining them packages 6 months from now, if they even see a single update, even though I have no use for them, even if they have ~zero users, and even if they will still be a massive drag that holds back other things I want to work on.

Ultimately, I think something like symbiflow-in-nix is a package better maintained elsewhere in a separate repository, and moved only to upstream once it's proven to be a stable set of projects with real user expectations.

---

But, as it stands, all of these patches will need to be reverted, because at the bare minimum the change for `postInstall` in yosys isn't acceptable or how I want to handle things going forward. (A replacement change will add plugin support for `yosys` that doesn't require any rebuilding anything, in return.)
