From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sun, 21 Feb 2021 02:28:25 +0000
Message-ID: <113054.c782783923@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782783923
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is a CVE, we should look for a patch and apply that. Even if something is EOL upstream, fixes can possibly still be backported or other distributions might be maintaining them after EOL. A very recent example of that would be 85cde0d60f57f56fb166384cebf74531c2051f06.

Actually, for something like go, are the releases in set intervals or otherwise known months/years in advance? If so, then we should ideally try and drop (or mark as insecure) releases that are going to be EOLd during the life of a release branch before branch-off. From what I remember that's how other we're trying to handle other things e.g. php or firefox-esr. It's obviously too late for that now, but that might be an option for future releases.

In this specific case, my preferred approach would be (or have been) reducing the dependencies on this go release, e.g. by backporting fixes from master where possible and only marking it as insecure (on the stable branch) if there are actual security issues found, for which we do not have patches.
