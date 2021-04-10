From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium fails to build on nixpkgs master
Date: Sat, 10 Apr 2021 09:48:24 +0000
Message-ID: <118931.c817109646@nixpkgs.nixlore.dev>
In-Reply-To: <118931@nixpkgs.nixlore.dev>
References: <118931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118931#issuecomment-817109646
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! Yes, https://github.com/NixOS/nixpkgs/commit/780fa5556a686076196e66aea0df62be0254f44d should've caused this as libva 2.11.0 added the "LibVA Protected Content API" (DRM :o). Not sure how this slipped through staging-next (don't we have the `tested` jobset there as well?).

Anyway, I see the following options:
- Override libva for Chromium to keep using 2.10.0 until Chromium M90 is released in a few days (I think https://github.com/chromium/chromium/commit/e0b362edd9b49143b89fc76c4a31dd5603b6fbd0 should fix it for M90)
- Use the following patch from Arch Linux: https://github.com/archlinux/svntogit-packages/blob/61b0ab526d2aa3c62fa20bb756461ca9a482f6c6/trunk/chromium-fix-libva-redef.patch
