From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Mon, 13 Dec 2021 18:11:27 +0000
Message-ID: <138386.c992738746@nixpkgs.nixlore.dev>
In-Reply-To: <138386@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#issuecomment-992738746
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another update of the branch.  This bumps the version to 8.1.13.0 (released on Friday, 2021-12-10) and updates URLs in some comments.  Besides, the branch is again rebased to current `nixos-unstable` (b0bf5f888d377dd2f36d90340df6dc9f035aaada). Tested again: The `tsm-client` package builds fine. The `dsmc` binary connects to a server and uploads files (tested within an NixOS 21.05 machine).

Note: My motivation to look for a new version in the first place was my suspicion that `tsm-client` might be affected by the current `log4j` problems.  It turned out it likely isn't, unless `enableGui` is turned on (`tsm-client` brings some `.jar`-files on its own, but nothing called `log4j` or an ldap connector).  However, while reading release notes I realized that each of those updates cumulated in the pull request at hand contains other security fixes.  I will prepare backport pull requests (just for the version bump to 8.1.13.0 ) for NixOS 21.11 and 21.05 shortly.
