From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Sun, 20 Mar 2022 10:07:50 +0000
Message-ID: <155044.c1073216216@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1073216216
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may be right. My reasons for believing that a comma separated list is allowed are two: (i) Fedora is using this syntax https://src.fedoraproject.org/rpms/xorg-x11-server-Xwayland/blob/f34/f/xorg-x11-server-Xwayland.spec and (ii) xwayland shares a lot of code with Xorg and the latter allows them in FontPath specifications. I should check source code.

No, I think you're right: it's just that the default (result of fonts.fontDir.enable) is a single path but it actually need no be one.

> why the system doesn't use that build of xwayland but another one (different hash).

Uhm, the `programs.xwayland` module is simply adding that build to `environment.systemPackages`.
It may be gdm or something has a hardcoded path to xwayland instead of looking a the PATH.
