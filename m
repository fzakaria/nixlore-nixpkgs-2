From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Mon, 03 May 2021 05:50:06 +0000
Message-ID: <121425.c831035812@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-831035812
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if it would support custom wheel houses and pypi servers like https://pypi.org/project/pypiserver/ to reuse pre-build wheels you build yourself.

@SuperSandro2000 I'm not sure if this can be accomplished. Pip uses the PEP 503 simple API to retrieve the list of available packages. This API does not contain information about the package release date. To be able to filter the packages by date, the proxy additionally queries the [warehouse json api](https://warehouse.pypa.io/api-reference/json.html). I assume that this API is not provided by alternative index servers.

It would be doable if your index only contained files for package names that also exist on pypi. But if it contains non public packages, then we needed some way to retrieve the release date.

But I agree that it would be nice to somehow be able to include pre-existing packages.
What we could do is:
 - provide the fetcher with a list of already existing .whl/.tar.gz/.zip package files
 - symlink these files into the downloads directory, so pip will recognize them as `already downloaded`
 - make the proxy filter the index responses to only contain exactly the one existing file for each associated package. (otherwise pip might decide to resolve to another file)
 
 Would this satisfy your use case somehow?
