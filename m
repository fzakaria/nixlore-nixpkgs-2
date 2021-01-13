From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.drivelib: init at 0.3.0, python3Packages.expiringdict: init at 1.2.1, git-annex-remote-googledrive: init at 1.3.0
Date: Wed, 13 Jan 2021 08:00:01 +0000
Message-ID: <104919.c759275516@nixpkgs.nixlore.dev>
In-Reply-To: <104919@nixpkgs.nixlore.dev>
References: <104919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104919#issuecomment-759275516
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
> You have the following options to fix this:
> 
>     * Tell pytest(CheckHook) where to find the tests included in the package
> 
>     * Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
> 
>     * If the Packages does not contain any tests add 'doCheck = false;'`and a`pythonImportsCheck`.

Ah, I missed that, sorry. Had thought tests ran as the build never complained unlike with git-annex-remote-googledrive, and I see now that I confused the build output of tenacity as a part of drivelib.

Switching over to `fetchFromGithub` tests now run, but they (pretty obviously) need a google auth token to pass, so I'll disable them.
