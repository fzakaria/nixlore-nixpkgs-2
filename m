From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 13:11:06 +0000
Message-ID: <121713.c835357517@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835357517
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm getting the impression that we maybe should add a means to query evry build status for a jobset at once instead of looking for some gains to reduce the run time of this script :| I could do it in theory as I have some experience with Perl, but not sure when I'll get to it.~~ This is already possible, see review below.
 
> I meant to ask about this at some point, but as a maintainer, I'm not actually sure what my responsibility would be for things that fail to build on aarch64, but succeed on x86. Do we have some script that automatically marks unsupported-platforms for things that build on x86, but fail to build on aarch64?

I would hold up on this for a few weeks at the very least. I am currently actively working on improving the situation for those platforms and it seems to me that the effort of checking the build failures manually and then either fixing them or marking the package as unsupported is reasonable, but will lead to a much higher quality outcome than just assuming that packages don't work if they don't build out of the box.

Especially darwin needs a bit of manual intervention for packages that should build fine.

Adding darwin and aarch64 only added little under 400 new failures which is something I'm confident can be addressed manually.
