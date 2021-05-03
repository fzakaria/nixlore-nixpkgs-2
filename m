From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Mon, 03 May 2021 06:37:54 +0000
Message-ID: <121425.c831054513@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-831054513
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another potential issue is that pypi has been known to remove versions of package to prevent "future installations" from receiving a bad release. Good in intention, but would break reproducibility for us as well.

Since [PEP 592](https://www.python.org/dev/peps/pep-0592/), those files would probably be yanked instead of deleted. Still, if a package is yanked, pip will want to resolve to another version. This can only be prevented by providing frozen requirements to the fetcher.
