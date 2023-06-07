From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update-python-libraries: always check PyPI
Date: Wed, 07 Jun 2023 20:46:02 +0000
Message-ID: <230747.c1581483460@nixpkgs.nixlore.dev>
In-Reply-To: <230747@nixpkgs.nixlore.dev>
References: <230747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230747#issuecomment-1581483460
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we check pypi for new releases if we fetch from github? If upstream is manually uploading there could totally be out of sync.

Consider the first two examples I presented:
  * aria2p: https://github.com/pawamoy/aria2p/releases vs https://pypi.org/project/aria2p/
  * eth-account: https://github.com/ethereum/eth-account/releases vs https://pypi.org/project/eth-account/

In the first, no new release has been published on GitHub in three years. The second has never used GitHub's releases feature. In these cases, since *tags* still exist corresponding to the PyPI version, we should update to the PyPI version instead of the latest GitHub release.

If upstream has published a version to PyPI and failed to even *tag* it in GitHub, but we fetch from GitHub, the update will fail to do anything; this is no worse than the status quo, and, short of changing the fetcher to point to PyPI, basically the best we can do.

If upstream has released a newer version on GitHub but not published it on PyPI, again the updater will fail. This would be a regression in functionality. I expect such cases to be exceedingly rare, given PyPI's role in the ecosystem, but would welcome evidence to the contrary.
