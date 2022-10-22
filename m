From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible conversion of the nixpkgs manual from docbook to mdbook
Date: Sat, 22 Oct 2022 02:16:11 +0000
Message-ID: <156309.c1287583140@nixpkgs.nixlore.dev>
In-Reply-To: <156309@nixpkgs.nixlore.dev>
References: <156309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156309#issuecomment-1287583140
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your examples show `{}` tags for I guess Pandoc to interpret which breaks the GitHub rendering specifically. Because of this, admonitions aren't using the CommonMark RFC syntax and instead are using blocks like `:::{.note}` vs. `:::note`.

I disagree that those syntaxes are esoteric though--they provide very useful features for writing articles and documentation that Markdown alone can't provide. If they are a better tool for the job, then having a to learn one of these non-hard languages with a spec that supports all needed features is better and the users will have learned, say reStructuredText, instead of yet another Nixpkgs-flavored Markdown.

---

I also just realized that by default, `mdbook` is reliant on `highlight.js` for syntax highlighting. This has some issues:

1. users with JavaScript disable for security reasons aren't supported
2. hundreds of thousands of users are going to need to waste CPU+battery, bandwidth, and rendering time to parse and do the syntax highlighting--the same parsing the previous user did--which is wasteful on big scale.

If this happens, I would at least expect syntax highlighting to be done at build time.
