From: "Dieken" <Dieken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk doesn't include serif fonts
Date: Thu, 08 Oct 2020 00:07:36 +0000
Message-ID: <99940.c705256268@nixpkgs.nixlore.dev>
In-Reply-To: <99940@nixpkgs.nixlore.dev>
References: <99940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99940#issuecomment-705256268
X-GitHub-Login: Dieken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 , thanks for your quick response!

Although `source-han-serif` is almost same, fontconfig can’t assure it will alway be selected for document using `noto-fonts-cjk`, there are a few other popular cjk font such as Arphic PR UMing & UKai, WenQuanYi, GNU freefont, GNU unifont.

https://packages.gentoo.org/packages/media-fonts/noto-cjk

Like Debian, Gentoo also packages separate ttc files.

https://www.freshports.org/x11-fonts/noto-sc/
FreeBSD even packages separate otf font, I guess this can save some memory and time for applications to load a font subset.

It’s a pity google doesn’t upload a single super otc file for noto serif cjk, but I guess the huge noto sans zip is uploaded to git by mistake, it’s kept there just to not break download url.

So I suggest just packaging 14 separate ttc file, it’s convenient enough compared to those separate otf files.

Another reminder, it’s better to also include a fontconfig configuration snippet like Debian and Gentoo.
