From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Tue, 28 Sep 2021 23:49:18 +0000
Message-ID: <138407.c929704394@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-929704394
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I interpret this right some of your changes, e.g. the http-client bump are meant to fix eval errors caused by the fact that our config file was relying on the latest hackage version. I am strongly in favor of preventing future update problems by putting those versions into extra-packages. Either manually when the eval errors come up or automatically with a smart regex or something.

To me, the eval errors aren't the biggest problem.

The release branches are meant to be "stable", so if a derivation exists in one of the release branches, it won't disappear in a future update.  But with this PR, if a user is using a package like `haskellPackages.http-client_0_7_8` and they update to a more recent 21.05 commit, then that package will disappear (and be replaced with `haskellPackages.http-client_0_7_9`).  This breaks the stability guarantees of the release branches.

I imagine we might be able to work around this problem by adding all of the extra package versions to `extra-packages` on every update.  

If we did that, then when running the update for the first time on 21.05, we would still have the old `haskellPackages.http-client_0_7_8`, and the new `haskellPackages.http-client_0_7_9` would be available as well.
