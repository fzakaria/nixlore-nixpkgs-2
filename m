From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a package for SoftMaker Office 2018
Date: Fri, 28 May 2021 13:50:58 +0000
Message-ID: <124592.c850434099@nixpkgs.nixlore.dev>
In-Reply-To: <124592@nixpkgs.nixlore.dev>
References: <124592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124592#issuecomment-850434099
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some policy about this, or is it just the usual practice?

We generally avoid shipping multiple versions of a package, since it increases the maintenance burden, and (as I mentioned they) typically have known bugs and vulnerabilities. The maintenance burden is even higher for unfree software (like SoftMaker Office), since unfree packages are only evaluated and not built by Hydra, so regressions are less visible.

There are exceptions to the single-version policy, but these are primarily libraries. Since some packages rely on older library versions, we have to provide them as well. 

> Also, with a specific package for a given edition of the office suite, it is allowed to install multiple editions in parallel. Is this still possible and easy using the override mechanism?

You can install multiple versions, but if you install them into a system or user profile, this can lead to issues if both packages use the same (symlinked) paths.

> Wouldn't it be more beneficial to have a mechanism to mark such packages as deprecated/unsupported/unsecure

We have such mechanisms (`meta` attributes). But these are generally used for unmaintained packages or packages where the upstreams are inactive (and thus vulnerabilities are not fixed).
