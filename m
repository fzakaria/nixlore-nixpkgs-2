From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Fri, 09 Sep 2022 10:53:05 +0000
Message-ID: <187359.c1241820683@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1241820683
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also fixed our usage of `mktemp` in `fetch-deps`, all our temporary files/directories now have a proper name and we dont hardcode `/tmp` anymore.
> 
> Do all packages also have a trap to clean up those temporary files afterwards?

That's not required since the `fetch-deps` script only generates the lockfile checked into nixpkgs, it already takes care of deleting all temporary files for you with a trap.

Only exception is the case theres no explicit path set to push the lockfile to, but no update scripts do that.
