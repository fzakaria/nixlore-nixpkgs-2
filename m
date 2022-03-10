From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-utils pulls inkscape to the system
Date: Thu, 10 Mar 2022 20:45:52 +0000
Message-ID: <163590.c1064487713@nixpkgs.nixlore.dev>
In-Reply-To: <163590@nixpkgs.nixlore.dev>
References: <163590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163590#issuecomment-1064487713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I would suggest just removing this code:

https://github.com/NixOS/nixpkgs/blob/b3b026509758cebbaa4e3173c1f1531102b28b64/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L18

It can cause unintended fallout in cases where it picks up stuff like Vala vapi files but I would expect it to be pretty minor – `share/icons` exists mostly just in app packages, not libraries.
