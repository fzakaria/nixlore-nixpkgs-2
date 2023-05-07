From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-python-libraries should use PyPI for determining latest versions
Date: Sun, 07 May 2023 06:34:09 +0000
Message-ID: <230424.c1537332217@nixpkgs.nixlore.dev>
In-Reply-To: <230424@nixpkgs.nixlore.dev>
References: <230424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230424#issuecomment-1537332217
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should stop actually fetching from GitHub. For GitHub-fetched libraries, I think we should get the list of tags from GitHub instead of the list of releases, get the latest version from PyPI (because there might be tags that don't correspond to releases), find the tag that, after stripping prefixes, matches the version we got from PyPI, and fetch that tag from GitHub per usual.

I guess we could use Repology for this instead of PyPI? But it'd be one more layer of indirection and potential delay, and I don't really see what it gets us.
