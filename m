From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: remove misleading documentation
Date: Wed, 21 Jun 2023 09:02:30 +0000
Message-ID: <238912.c1600465935@nixpkgs.nixlore.dev>
In-Reply-To: <238912@nixpkgs.nixlore.dev>
References: <238912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238912#issuecomment-1600465935
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbraud you mentioned the nixos manual and "various online sources" in https://github.com/NixOS/nixpkgs/pull/222236#discussion_r1143289203, would you mind sharing links?
Hopefully my commit message is good enough but I've never read anything saying that greyscale AA should be disabled on high resolution displays.

As for hinting, it should converge to a noop as resolution increases, so at worst it'll just waste a few CPU cycles, but it should never have any negative impact on rendering, so there's no reason to recommend turning it off. At low resolutions, it will make a fairly noticeable difference to the way glyphs are drawn, but whether to disable it is subjective preference.

Subpixel AA is the one setting that is potentially detrimental at every resolution. Diminishing returns at high resolutions means it's safe to disable to remove the drawback without making anything look worse, so I left that suggestion in.

-----

Side note, I've read through the discussion threads for the mentioned PRs and I generally agree that the defaults should not be touched. However, the documentation should be accurate, so if it makes recommendations, those should be based on
- expert opinions (what do the text rendering stack maintainers have to say? font designers?)
- the state of the art (what do other OSes ship?)
