From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sun, 21 Feb 2021 06:19:23 +0000
Message-ID: <113054.c782807603@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782807603
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is a CVE, we should look for a patch and apply that. Even if something is EOL upstream, fixes can possibly still be backported or other distributions might be maintaining them after EOL.

> In this specific case, my preferred approach would be (or have been) reducing the dependencies on this go release, e.g. by backporting fixes from master where possible

Who's going to do deal with this on an ongoing basis?

> if there are actual security issues found, for which we do not have patches.

Who's looking for security issues in EOL software versions?

> are the releases in set intervals or otherwise known months/years in advance?

Yes. They aren't set in stone but it's a new release every six months and they are EOL when there is two newer releases.

>  If so, then we should ideally try and drop (or mark as insecure) releases that are going to be EOLd during the life of a release branch before branch-off.

For `20.09` we would have disabled/removed `1.13` and `1.14` leaving a month old `1.15` as the only working version of `go`. We would have been trading the limited breakage we have now for lots of breakage at the start of the release.
