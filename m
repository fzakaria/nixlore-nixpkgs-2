From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuPDF thinks it wasn't built with a new-enough FreeGLUT, yet there doesn't appear to exist a new-enough FreeGLUT for it
Date: Thu, 19 Nov 2020 18:17:15 +0000
Message-ID: <104017.c730551252@nixpkgs.nixlore.dev>
In-Reply-To: <104017@nixpkgs.nixlore.dev>
References: <104017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104017#issuecomment-730551252
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh wrote—
> According to https://git.ghostscript.com/?p=mupdf.git;a=commit;h=06c999fec01863a90824ba2f9f3ce98ea1a967d3, they bundle a modified version of FreeGLUT. They probably bumped the `GLUT_API_VERSION` in that bundled version..

Ah, that explains it. Their FreeGLUT looks to be [here](https://git.ghostscript.com/?p=thirdparty-freeglut.git;a=summary) and to be ten patches atop a 2015 version of FreeGLUT, 3.0.0, with the following years' worth of upstream development not merged in, except for a single patch to make it build under GCC 10.


Tor Andersson wrote—
> Linux distribution maintainers build MuPDF without linking to our modified FreeGLUT, so miss out on important features. I'm tired of educating users that the bug is with the distribution shipped mupdf, not on our end.

Perhaps more than one of us on the distro side find this dependency bundling and insistence on it tiresome too.... I wouldn't mind if this issue were resolved simply by patching out the warning. (We're not big enough that they might find out and add some code just to take revenge on us, riiight...?)
