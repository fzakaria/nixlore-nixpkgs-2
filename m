From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.72 -> 3.73, fix CVE-2021-43527
Date: Thu, 02 Dec 2021 00:19:46 +0000
Message-ID: <148219.c984176857@nixpkgs.nixlore.dev>
In-Reply-To: <148219@nixpkgs.nixlore.dev>
References: <148219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148219#issuecomment-984176857
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: This vulnerability does NOT impact Mozilla Firefox. However, email clients and PDF viewers that use NSS for signature verification, such as Thunderbird, LibreOffice, Evolution and Evince are believed to be impacted.

I'm fine with this going to `master`. 

Please note that this won't apply to `release-21.05`, as we have NSS 3.64 there. I see two options there:
- We could update that to 3.68.1 ESR. (I prepared that in https://github.com/NixOS/nixpkgs/pull/148225)
- We could try and backport https://hg.mozilla.org/projects/nss/rev/dea71cbef9e03636f37c6cb120f8deccce6e17dd
