From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weasyprint: 52 -> 53.4
Date: Wed, 17 Nov 2021 22:07:18 +0000
Message-ID: <146315.c972127040@nixpkgs.nixlore.dev>
In-Reply-To: <146315@nixpkgs.nixlore.dev>
References: <146315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146315#issuecomment-972127040
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't explain why it's happening now but wasn't before:
>
> ```
> 
>     @assert_no_logs
>     def test_font_stretch():
>         page, = render_pages('''
>           <style>
>             p { float: left; font-family: %s }
>           </style>
>           <p>Hello, world!</p>
>           <p style="font-stretch: condensed">Hello, world!</p>
>         ''' % SANS_FONTS)
>         html, = page.children
>         body, = html.children
>         p_1, p_2 = body.children
>         normal = p_1.width
>         condensed = p_2.width
> >       assert condensed < normal
> E       assert 101.1953125 < 101.1953125
> 
> /build/weasyprint-53.4/tests/layout/test_inline.py:654: AssertionError
> ```
>
> `python38Packages.weasyprint` on nixos x86_64.
>
> Edit: and macos 10.15

I removed the `-k "not test_font_stretch"` part of the pytest invocation when I added your suggestion (it worked on my NixOS laptop). I've reverted it now.

Thank you for being thorough! ^^
