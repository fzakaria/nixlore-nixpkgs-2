From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Sat, 26 Sep 2020 12:52:07 +0000
Message-ID: <91674.c699491723@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699491723
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sorixelle & @Beskhue Hmm, that's strange. It dynamically links to libzest here: https://github.com/zynaddsubfx/zynaddsubfx/blob/3.0.5/src/Plugin/ZynAddSubFX/ZynAddSubFX-UI-Zest.cpp#L68-L72.

But when `ZynFusionDir` is specified in the build, it should automatically set up `LD_LIBRARY_PATH` before starting the UI: https://github.com/zynaddsubfx/zynaddsubfx/blob/3.0.5/src/main.cpp#L705-L740.

I will try it out in Ardour to try to reproduce it.
