From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Thu, 18 Nov 2021 16:32:44 +0000
Message-ID: <140168.c973034561@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-973034561
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a PR that updates the bash patches #146463 . One of those is a critical malloc bug fix. I would tend to merge this to master, but thought I should ask since this will trigger quite a lot of rebuilds.
The PR itself was open a bit early and one of the mirror for the patch returns a 404, however if an evaluation is retriggered today, it should work no problem.

IMO, this should be pushed to staging, and then backported. Adding it to staging-next will likely delay the release.

The critical malloc issue seems to only be present in some instances. If there's a critical CVE that has been identified, then I think it would warrant going directly into master, but I haven't seen that.

From https://lists.gnu.org/archive/html/bug-bash/2021-10/msg00055.html it's not clear if this an underlying issue with systemd or bash. Bash seems to be doing the proper, "I allocated this much for you, that's all you get". While systemd is like, "yes, but I can take up to this amount, because it's free real estate."
