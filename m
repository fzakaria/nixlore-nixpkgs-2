From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Sun, 20 Mar 2022 07:56:09 +0000
Message-ID: <155044.c1073192099@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1073192099
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not correct: it should be a single path, not a list of comma-separated paths.

You may be right. My reasons for believing that a comma separated list is allowed are two: (i) Fedora is using this syntax https://src.fedoraproject.org/rpms/xorg-x11-server-Xwayland/blob/f34/f/xorg-x11-server-Xwayland.spec and (ii) `xwayland` shares a lot of code with `Xorg` and the latter allows them in `FontPath` specifications. I should check source code.

Let's assume that the syntax is indeed wrong. In any case the build is successful. What I do not understand is why the system doesn't use that build of `xwayland` but another one (different hash).

> Then maybe Xwayland doesn't support this font format? I'm not sure, you should try reporting this over to the X.org devs.

The font format is supported as can be verified by adding the path at runtime with `xset fb+ /run/current-system/sw/share/ghostscript/fonts; xset fb rehash` (having `ghostscript` installed). With this all is well and `xfig` displays text with the right fonts.
