From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename fetchPypi -> fetchFromPyPI
Date: Thu, 18 Nov 2021 20:30:19 +0000
Message-ID: <119896.c973236966@nixpkgs.nixlore.dev>
In-Reply-To: <119896@nixpkgs.nixlore.dev>
References: <119896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119896#issuecomment-973236966
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're going to make a change I think it is preferable to have it instead generate an url that needs to explicitly be used with a fetcher (fetchurl), the reason being this function does not actually implement a fetcher, only a routine for computing an url.

You are suggesting something like this below?

```nix
src = fetchurl {
   url = pypiurl pname version;
   hash = "...";
}
```

I think it is not a useful distinction. 
- First, because for the end user, the only thing he thinks is "well, I have seen a new Python package on PyPI; so I will use fetchFromPyPI". The user do not need to know the inner functioning of fetchFromPyPI.
- Second, because, well, under the hood, `fetchFrom...` uses the lower level `fetchgit, fetchsvn,...` fetchers.
