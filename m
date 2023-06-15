From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update-python-libraries: always check PyPI
Date: Thu, 15 Jun 2023 13:57:19 +0000
Message-ID: <230747.c1593124218@nixpkgs.nixlore.dev>
In-Reply-To: <230747@nixpkgs.nixlore.dev>
References: <230747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230747#issuecomment-1593124218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the first, no new release has been published on GitHub in three years. The second has never used GitHub's releases feature. In these cases, since tags still exist corresponding to the PyPI version, we should update to the PyPI version instead of the latest GitHub release.

If the project is not using any github releases then I think we should solely rely on git tags. I think we can easily filter out pre-releases by removing releases tagged as them and dropping any git tag that has some letter behind the version numbers.

> In these cases, since _tags_ still exist corresponding to the PyPI version, we should update to the PyPI version instead of the latest GitHub release.

No, we should update to the git tags when a git fetcher is used. We cannot rely that the tags match the pypi releases and given my experience with the pypi ecosystem I have no trust in it to keep them in sync across the board.
