From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Sat, 18 Feb 2023 18:52:35 +0000
Message-ID: <206949.c1435739135@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1435739135
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the thankful help of @konst-aa we have reworked this, so that the generated dependency list is written as a TOML file. So the giant ocaml dependency is gone and we are now using chicken itself to do the parsing of the eggs. We would like to keep the commits separate to allow for the attribution of the respective changes.

Also, I have thought about the documentation as well. It might be, that we do not need it after all. Because there are no breaking changes for users, there are only more packages. All that would need to be done from a maintaining point of view is to run the update script every once in a while, and that is something that was not done until now of course.

Maybe we should just setup something like is done for terraform https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml and let our update script run once a week or so. But that can also be done once we have had a few manual iterations to sort out any potential breakings.

From my side, there are no more changes needed and this PR is ready for review/merge.
