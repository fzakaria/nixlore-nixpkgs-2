From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuPDF thinks it wasn't built with a new-enough FreeGLUT, yet there doesn't appear to exist a new-enough FreeGLUT for it
Date: Thu, 11 Feb 2021 23:07:24 +0000
Message-ID: <104017.c777853207@nixpkgs.nixlore.dev>
In-Reply-To: <104017@nixpkgs.nixlore.dev>
References: <104017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104017#issuecomment-777853207
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit into this. There seems to be an attempt at upstreaming [here](https://github.com/dcnieho/FreeGLUT/pull/62), which got stuck in discussions on API changes (not a trivial decision as freeGLUT already tries to replace a given API).
The patches used for MuPDF basically add Unicode input and Clipboard access and only a subset is required for *nix/X11:
https://git.ghostscript.com/?p=thirdparty-freeglut.git;a=commitdiff;h=21c0cc45140637c7fa558a040c7360837b22fa1f
https://git.ghostscript.com/?p=thirdparty-freeglut.git;a=commitdiff;h=850d2102eb302bdd03fd81af6b6becdb1f3ae2e0
https://git.ghostscript.com/?p=thirdparty-freeglut.git;a=commitdiff;h=2ba99eb5264fcc0c3c817dc515aef4b630b419b1
https://git.ghostscript.com/?p=thirdparty-freeglut.git;a=commitdiff;h=0167cb31430c9de8e0beca41ffec6fea17d987e5
https://git.ghostscript.com/?p=thirdparty-freeglut.git;a=commitdiff;h=036b32e52c59b968ce639e94740e684b3cf6cba9
https://git.ghostscript.com/?p=thirdparty-freeglut.git;a=commitdiff;h=21f059e4b1489d3fab3f94a65ebebc0f80886237
These include the API version change to 6, compared to upstream. It should be possible to rebase this patchset from freeGLUT 3.0.0 to the current 3.2.1 (we can drop the Windows-related parts). Maybe @ccxvii is also interested in rebasing the patchset.
That said, for those that prefer browsing code on GitHub, the patchset is also mirrored [here](https://github.com/ArtifexSoftware/thirdparty-freeglut).
