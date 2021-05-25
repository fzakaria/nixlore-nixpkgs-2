From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 21:21:01 +0000
Message-ID: <124299.c848273421@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848273421
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Are there other options?
> >
> > Would it (for now) be easier to keep `proj` as proj 7 and have `proj_8` for packages requiring the newer proj 8? [...]
>
> Why would we do that?

I'm not saying we _should_ do that, I'm only suggesting it as an option, because there was a question about "other options". The upside _might_ be that we can keep more packages not-broken with less work / headaches. Off course, that'd only be the case if it leads to fewer version conflicts for packages that depend on proj via several ways. Whether or not that'd be the case I don't know; it's what I wanted to ask by "Would it be easier [...]?".

> We shouldn't enslave ourselves to poorly maintained upstream projects.

Of course not. If we went that way, it'd have to remain a temporary measure until a sufficient number of upstream projects have caught up. Then `proj` would become proj 8 and a `proj_7` would only be kept around if absolutely needed.

> If I understand it correctly, the API change was done in PROJ 6, the old API was deprecated in PROJ 7 and removed in PROJ 8.

It seems the old API and the old header `<proj_api.h>` was deprecated even already with 5.0.0, though it's not clear to me whether the API provided by the new header `<proj.h>`changed again significantly from 5.x to 6. Indeed the old API and header were removed with proj 8.

But the new API didn't just mean different function names and function signatures: The new API reflects a new model how the library works and how it should be used (see ["Background" in the guide for "Version 4 to 5 API Migration"](https://proj.org/development/migration.html#background)), so depending on how the library was used, adopting the new API could have been non-trivial and might have been postponed even by otherwise relatively well-maintained, if though maybe not very fast-paced upstream projects. (See e.g. https://github.com/osmcode/libosmium/issues/295#issuecomment-615875721, though libosmium wants to eventually get rid of proj altogether, if I understood correctly.)

(I'm not here to defend these upstream projects or their upstream maintainers, just to offer a plausible explanation why so many projects depending on proj seem to still depend on the old API.)

> I see no reason not to mark these packages as broken and leave it up to their users to replace `proj` with `proj_7` in an overlay.

If there's a reason to bump `proj` already now, we should definitely do that. Though AFAIK the old proj versions don't have any known security issues and more nixpkgs users might use proj through one of the projects still depending on the old API than directly, so postponing the bump and not forcing the work of configuring an overlay on those users might be more user friendly.

But as already written: If that approach doesn't lead to fewer version conflicts, let's just bump `proj` anyway.
