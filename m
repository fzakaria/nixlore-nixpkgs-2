From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.7.3 -> 1.8.0
Date: Mon, 05 Sep 2022 08:28:04 +0000
Message-ID: <189656.c1236693118@nixpkgs.nixlore.dev>
In-Reply-To: <189656@nixpkgs.nixlore.dev>
References: <189656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189656#issuecomment-1236693118
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon 05 Sep 2022, Michal Sojka wrote:
> 
> On Sun, Sep 04 2022, ninjin wrote:
> > Thanks, looks good to me! Only minor comment I would have is that you
> > could remove “# Run tests in parallel” as it is kind of obvious from
> > the name of the variable what it does. Other than that, I think this
> > looks good to merge.
> 
> Done.

You have my mark of approval. @7c6f434c, are you happy to have a last sanity check and merge?

> > I have very limited experience with wrappers as it feels like “not the
> > right way” (tm) for at least the issues I have encountered with binary
> > artifacts and Julia.
> 
> Actually, wrappers are used at many places in Nixpkgs. Basically, all
> programs that use some kind of plugins (e.g. all Gtk and Qt apps)
> usually need wrappers, which tell the apps via environment variables, in
> which store path to find the plugins.

No disagreement there, just that it is, from my perspective, generally a last resort when “the true way” (tm) fails. On that note, this entire package is a result of me failing to package Julia “properly” by building it from source and then being hammered with test failure after test failure over two months. '^^

> > Rather, after discussing with several of the people responsible for
> > Julia packaging and members of the Nix community I think that what we
> > ideally need to do is patch Pkg.jl along the lines of what rustup does
> > and rebuild the Julia standard library. 
> 
> I agree that this sounds like more correct way. I was afraid of digging
> into Pkg.jl myself.

The code is not that scary, do have a look if you want to.

> > I have code working for the latter, but have not had the
> > time/motivation to work on the latter for over a year. Not sure if
> > this would work with OpenGL/Vulkan since I a do not know how they are
> > packaged for Julia, 
> 
> The problem with OpenGL and Vulkan libraries is that their vendor and
> usually also version should match the in-kernel drivers. So that they
> cannot be a part of Julia closure but must be provided by the system. In
> NixOS, they are available in /run/opengl-driver and binary artefacts
> don't tell the linker to look there. But if we're able to patch the
> interpreter, it should be also easy to add /run/opengl-driver to RPATH.
> However, this would be correct only on NixOS. So maybe, we would need a
> NixOS wrapper anyway.

Roger that, it sounds sensible and sorry for not being able to provide guidance.

> > but it should resolve pretty much every binary artifact out there as
> > they are statically compiled and only need to have their interpreter
> > fixed.
> >
> > In terms of what the interpreter patching would look like, it is
> > fairly simple [1]. What is tricky is how to cleanly do this upon
> > installation and preferably with overlays (was that the correct term?)
> > so that we do not alter the binary artifacts managed by Pkg.jl and
> > break their hashes. It is probably something that can be done in a few
> > days if you know what you are doing.
> >
> > [1]: https://git.sr.ht/~ninjin/julia-nix/commit/1980696738dcca0963de0423c966f4ae8c13432a
> 
> Great I'll definitely look at that.

Please do. Feel free to send me an e-mail if you take it on if you think I can help and know that the people in #releases over on the Julia Slack are very helpful.
