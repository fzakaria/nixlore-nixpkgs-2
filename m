From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Mon, 03 May 2021 17:47:33 +0000
Message-ID: <121425.c831421797@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-831421797
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is problematic if you want to use say an older nixpkgs, and cannot use
the binary cache.

I guess the only reason why a different nixpkgs would result in another output here would be the version of pip which might introduce a change in the resolver.
The fetcher could be adapted to first download a specific version of pip and then always use this pip to resolve the packages.

In this case it might probably be a good idea to rename the fetcher to something like `fetchPythonRequirementsPip_21_0_1` to make the dependency on pip's version very clear and force users to touch the code in case this version of the fetcher is not available in a specific nixpkgs.

But I have to admit, it is getting a bit more exotic now. If this is not wanted in nixpkgs, I can just push it to some other repo.
