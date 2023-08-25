From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libhelium
Date: Fri, 25 Aug 2023 05:33:59 +0000
Message-ID: <250997.c1692785782@nixpkgs.nixlore.dev>
In-Reply-To: <250997@nixpkgs.nixlore.dev>
References: <250997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250997#issuecomment-1692785782
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 I've tried contacting you and @jtojnar over Element, but I didn't receive a response. Perhaps you're both busy atm.

If you don't mind, can you check out my progress at [all-patch-work-for-skiff-and-helium](https://github.com/Ashvith10/nixpkgs/tree/all-patch-work-for-skiff-and-helium)? It's a messy branch, but I plan to make separate branches for a cleaner PR. Here's what the branch includes:

- skiff-desktop
- tau-helium GTK3/4 theme
- tau-hydrogen icon theme
- libhelium
- libbismuth

For now, I've disabled building the optional dependency for `libhelium` that is `libbismuth`. The build keeps failing because meson switches to absolute path for some reason. I've worked closely with the actual devs, and they were kind enough to make amends with meson for nixpkg compatibility.

But I was never able to deal with [find_program](https://github.com/mesonbuild/meson/issues/7453). Perhaps this dependency going to be shelled out soon, but since it's a requirement to test the demo app at least for the time being, I've felt that it was necessary to add the same.

Another issue is that I've made a mess of the theme file. It is a dependency for both libhelium (which is how it should be) and skiff-desktop. I'm very much new to GTK4, so I'd love your input.
