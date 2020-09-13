From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Sun, 13 Sep 2020 20:43:47 +0000
Message-ID: <97242.c691722762@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-691722762
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least kdeApplications.kmime is failing to build on the release-20.09 branch, because it is looking for a Qt version >= 5.13. In general the kdeApplications seem to need some fixing on the release-20.09 branch.

I will take a look, but I'm not sure if this will be fixable in a way that people like. Plasma 5.18 requires Qt 5.12, and for the sake of closure size we can't build Plasma with Qt 5.12 and Applications with Qt 5.15. It might be possible to build the core applications with Qt 5.12 (applications such as Konsole and Dolphin, that ship as part of the default environment). However, anything that gets built with Qt 5.15 will not be themed in the default environment! We may need to downgrade back to KDE Applications 20.04. I don't want to do that, but it wouldn't be as bad as it seems: Applications gets security updates much longer than Plasma and Frameworks and Applications 20.08 will be made obsolete by Applications 20.12 anyway.
