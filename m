From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 15 Jan 2021 21:20:11 +0000
Message-ID: <100655.c761203040@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-761203040
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to intrude in the conversation, and so late at that, but after roughly 2 weeks of intense labor, I think I'm finally able to propose a solution to this. I have already been able to run Sekiro with a modified pressure vessel (and proton GE 5.21 instead of stock 5.13, but will test that later, I don't think it matters). I still have a few things to take care of before I can consider my changes a final solution, but it's getting somewhere. Currently, I'm trying to run with nvidia hardware rendering, I previously could only use software.

## What did I do?

### Nix

Let's start with the nix side, as that's simpler, even though it took more time to do. I created a nix expression (smvc, read expression as a package, or as an environment) that prepares an FHS folder structure just like pressure-vessel expects, _but doesn't bwrap it_, so it's unlike the steam expression. The biggest pain here was finding all the dependencies and right paths, since there's a lot o runtime loading and just running ldd through pressure vessel wouldn't suffice. It doesn't bwap the dependencies because pressure-vessel can already do that, I I took advantage of that feature.

### Steam

Now we get to the meat of it. The way pressure-vessel builds its environment is by first mounting the entire root file system in bwrap, and calling capsule-capture-libs inside that. capsule-capture-libs is an utility that does more or less what ld.so does to find dependencies, then copies them to a /tmp directory commom to the host and the container. An important feature of this utility is that it allows to specify a root to look into, instead of /. So, the first thing I did was get it to read the nix store path created previously instead of /. To such end, I first added an env variable to pressure-vessel-wrap that propagated the new provider root, but then I discovered `PRESSURE_VESSEL_GRAPHICS_PROVIDER`, a variable already integrated with pressure-vessel that allowed me to do it a bit easier. So we put the path in there when wrapping Steam, and now pressure-vessel will (with some extra modification to use the overriden provider a bit more than before) do its search relative to it.

Another problem was the dynamic linker. All of pressure vessels binaries expect /lib64/ld-linux-x86-64.so.2, but we don't have that. So I changed the scripts and code to call everything with an explicit linker, overridable through `LD_LINUX`. This had the nasty side-effect of breaking the logic to find the executable's own directory, so I had to redo that to use /proc/self/cmdline instead of /proc/self/exe. Also I didn't consider patchelf an option, steam would re-download them from time to time.

There was also a small patch to capsule-capture-libs, as to allow passing a custom ld.so.cache location, which pressure-vessel-wrap would give to it.

## What do I still have to do?

I'm currently working on hardware rendering. I think the problem was a version mismatch between my system and the FHS env I built for pressure-vessel, but I have to wait for everything to build and update to be sure.

After that's ironed out, there's a few miscellaneous things, like proper formatting and removing some temporary hacks. Also, I don't have AMD, so it might not work for anyone who has, though AMD's driver story is much better, I've heard.

After doing these things, @smvc, am I allowed to open pull requests to steam-runtime-tools and libcapsule for us to discuss this in more detail? I would think so, but just in case. If not I can send the patches for analysis. Also, if you see any imediate problems, like not meeting the goals of steam, I'm willing to adapt my modifications.

Additionally, my vacation time to work on this is nearing its end, so I may take a while to finish everything.
