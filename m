From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Thu, 02 Jun 2022 18:06:58 +0000
Message-ID: <170355.c1145161772@nixpkgs.nixlore.dev>
In-Reply-To: <170355@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#issuecomment-1145161772
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Small request: could you please put the version bump in a commit by itself that does nothing else?

They changed the directory layout between the revisions (the directory `phaseIII_only` is gone), so I don't see a way to make a version update work without including the new font selection script. And that's pretty much f4cad5a54855ad872a5e7ca38df0b5d1de8c8f53, with a few testing changes thrown in.

> I'm leaving town tomorrow morning and if I try to get it done before then I will end up doing a sloppy/rushed job. This will need to wait until mid/late next week.

I ended up working most of this out, https://github.com/Mathnerd314/nixpkgs/commit/1ca433ac84cf5dec3a06f19ad2f61fdb56ba5175. The resulting package even seems to work on my system (opening the default help / tutorial thing), yay! It still says:
```
06/02/22-12:04:57 ERROR failed to register crengine font: cannot register font <./fonts/noto/NotoSerif-BoldItalic.ttf>
06/02/22-12:04:57 ERROR failed to register crengine font: cannot register font <./fonts/noto/NotoSerif-Regular.ttf>
```
though. This means Noto Serif renders in italic if you select it.

But there's no rush, this PR is pretty much stalled while the various variable font issues work themselves out.
