From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible conversion of the nixpkgs manual from docbook to mdbook
Date: Sun, 06 Jul 2025 10:37:22 +0000
Message-ID: <156309.c3041301766@nixpkgs.nixlore.dev>
In-Reply-To: <156309@nixpkgs.nixlore.dev>
References: <156309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156309#issuecomment-3041301766
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reply
> > I disagree that those syntaxes are esoteric though--they provide very useful features for writing articles and documentation that Markdown alone can't provide. If they are a better tool for the job, then having a to learn one of these non-hard languages with a spec that supports all needed features is better and the users will have learned, say reStructuredText, instead of yet another Nixpkgs-flavored Markdown.
>
> This has already been settled by RFC 0072 so there is really no point in re-opening the format conversation. Markdown with custom extensions was chosen as it allows people to achieve 90% using a familiar syntax. All other languages are at least an order of magnitude less often used and thus present a barrier to entry for contributing to documentation.
>
> The comparative rarity of those languages also means that user will need to learn them not once but multiple times. Users typically do not write documentation very often so their brain will undoubtedly end up garbage collecting the jumble of random punctuation. Here at least DocBook had the advantage of a trivial syntax with somewhat memorable tags, that could be auto-completed by editor when not sure.
>
> But again, that part of discussion is over and we should now focus on choosing the toolchain.
>
> > I also just realized that by default, `mdbook` is reliant on `highlight.js` for syntax highlighting. This has some issues:
> > ```
> > 1. users with JavaScript disable for security reasons aren't supported
> > ```
>
> I would argue that is pretty insignificant, as far issues with it go. Slightly more annoyingly, the search functionality is reliant on JavaScript as well. But even that can be worked around.
>
> For large manuals the lack of proper handling of references is pretty noticeable.
>
> And, of course, since we agreed on extending CommonMark, the poor extensibility support is annoying as well.
>
> > ```
> > 2. hundreds of thousands of users are going to need to waste CPU+battery, bandwidth, and rendering time to parse and do the syntax highlighting--the same parsing the previous user did--which is wasteful on big scale.
> > ```
>
> That will probably by negligible compared to the use of resources by Nix itself. And do not forget the opportunity cost of spending developer time on something that is in many eyes “good enough”. The harsh reality is that build-time syntax highlighting will probably only be implemented if someone who cares does that.

Well I will consider making a module `nixos-render-docs-mdbook` to render for mdbook I will start it as unoffical repo and if people use it then I will upstream it.
