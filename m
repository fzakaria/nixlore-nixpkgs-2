From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 30 Mar 2021 18:26:44 +0000
Message-ID: <108063.c810480926@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-810480926
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Have you thought about how the whole website could be built with this infrastructure?
> 
> No, but I expect mmdoc will be needlessly constraining to use for a general purpose website. I am working on using it for my personal website though.

Let's see how it goes for you, and how it can go for us.

With the Mobile NixOS site I have seen *great value* in having a common build for the doc and site; visual and rendering bugs in the documentation are the same.

So it'd be really nice if the mmdoc tooling could be extended along the way to work for the NixOS website too.

>> Would it make sense to have one build pipeline for the complete website including all manuals?
> 
> I don't know how the website is built currently, but I don't think anything here limits it from being built alongside the rest of the website.

In my opinion it would help to better understand how it all works. Having two distinct builds for the manual vs. the site could cause confusion. At the same time it would create a sort of monoculture and it would be easy to drift away from strictly being compatible with commonmark+well defined extensions.

I guess in there the main issue will be: how hard is it to customize the layout. Since mmdoc looks to be really simple, AFAICT, I am saying it's likely going to be usable to generate the website docs, **even** if we don't use mmdoc to generate the pages.

>> Do you have ideas for a design where the manuals are tightly integrated into the website, from an end-user perspective.
>
> Not yet. I'll probably need to add a bit of templating so some HTML and styling can be injected to style it seamlessly.

Oh, and here it is, that's the main issue I was speaking about.

As far as *designing* for integration with the website, it's not mmdoc's job. It'll be the website team's job to better integrate it. Though note that in my opinion, that pre-baked custom style should *also* be used for the local documentation.
