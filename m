From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.12.0 -> 0.12.2
Date: Sun, 04 Sep 2022 18:24:23 +0000
Message-ID: <179088.c1236391716@nixpkgs.nixlore.dev>
In-Reply-To: <179088@nixpkgs.nixlore.dev>
References: <179088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179088#issuecomment-1236391716
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is knownVulnerabilities and can it be removed?

I am not sure if the question goes to my direction. In the `meta` part of the derivation there is a field `knownVulnerabilities`. There was a security issue with the original project and the original author stopped the project. With 0.12 the project was forked/transfered to motivated community, who did then a code review to check if untrusty code was submitted.
0.12 is the first "trusted" again. Our derivation currently checks if the version is lower than (similar thing like for broken packages).

About breaking my snippet:
As the `knownVulnerabilities` code block uses `lib.versionOlder` a version like `unstable-<date>` will cause `lib.versionOlder` to be true, which then results in printing that the version is affected by a known Vulnerability, which is not the case. So using another suggested version format from RFC107, is possibly "better" when not removing the `knownVulnerabilities` attribute.

From my point of view enough time has passed to remove that warning again on master, but i am not the/a maintainer, but just a random dude using noisetorch, who has an interest in having a recent version.
But like i said i am not sure if you actually asked for that explanation.

> -s -w is missing from ldflags.

Thats actually strange, at least for me github does not show that as a difference, to there you are right, that should be added again, as its saving some MB of space.
