From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/source-types.nix: remove redundant sourceType
Date: Tue, 07 Jun 2022 18:45:23 +0000
Message-ID: <175498.c1149039015@nixpkgs.nixlore.dev>
In-Reply-To: <175498@nixpkgs.nixlore.dev>
References: <175498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175498#issuecomment-1149039015
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *...marking src derivations with provenance...*

This is something I thought about while I've been trawling through nixpkgs - the problem with it is in many cases a file we download *contains* binary elements, but we don't *use* them. A number of java packages for instance include a pre-built `.jar` for convenience, but we ignore it and build from source. We also have some packages that very cleverly download an electron-based app, pull the `app.asar` file out of it (which is essentially like a tarball of minified javascript and other resources) and jam it in to our own electron. So the `src` has all kinds of binary elements, but the resulting package is clean.

Which reminds me we should probably add a `minifiedSource` type.

> > We should perhaps amend the guidelines to state that a _missing_ or `null` `sourceProvenance` is assumed to be `[ fromSource ]`, whereas an empty list has no special meaning.
> 
> That would leave no way to express "no promises, because nobody has looked yet", which is by far the most common situation right now (and probably for the forseeable future). I think the fact that a missing attribute means "no promises" was one of the strong points of your RFC. I liked that a lot, I hope we keep it.

Could still explicitly set `meta.sourceProvenance = null;`.

> 
> > it would probably be better to match the license-handling behaviour.
> 
> I may have mentioned this before, but `meta.license` was the result of evolution rather than design, and as a mandatory field present in every package definition it is really painful to change anything about it. Also: `sourceProvenance` already diverges from it simply because you're allowed to omit `sourceProvenance` entirely, but `license` is mandatory.

I realize this, but it still doesn't mean source types should diverge unless they are *explicitly* better (I won't say _indisputably_ because this is the internet). Ideally using a design that is able to be ported back to the licenses system if it's successful.

The licenses-style design starts off with a couple of points in its column because of consistency, and it also has the advantage of being able to filter both "by license" and "by package" with short expressions. So - I'd only personally support something that can do this and more.

For a clean-slate design, my thinking would be around having a single (replaceable) default deciding function that calls out to another per-(license/sourcetype) function in its inner loop. Though it would also be nice to be able to replace the top-level function while still being able to defer a decision back to the default function ... possibly by returning `null`? ... or making the default function accessible through `lib`? Not sure, but the aim would be to allow custom quirks to be added without having to re-implement the whole default function (this is currently achieved by the predicate's decision being AND-ed with the default function's I think?).
