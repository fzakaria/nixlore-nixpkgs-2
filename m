From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Thu, 09 Jun 2022 05:48:10 +0000
Message-ID: <176464.c1150697456@nixpkgs.nixlore.dev>
In-Reply-To: <176464@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#issuecomment-1150697456
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think we are in a good state here now!
> > @Mindavi what do you think? Can we merge this soon?
> 
> I think we can merge this soon-ish. I want to do some testing, but I tried out an older version (from yesterday) and that was already looking promising. Let's also address the review comments 😄.
> 
> Just to get some idea of the status:
> 
>     1. For any package _not_ using meson, we don't need to add the hook, right? It should work out of the box?
> 
>     2. For any package using meson we need the hook because meson does it's own handing of gobject-introspection, correct?
> 
> 
> I'm not really sure if we really want to make a separate hook or if we always want to do this when meson and gobject-introspection are both used. I think it would be more convenient and cause less friction if we could automatically add the cross-file when needed instead of having to explicitly define it.
> 
> In general, most of this is looking good!

The hook is not always needed even with meson, small example
json-glib doesn't need it while gtk3 does
