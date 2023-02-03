From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Fri, 03 Feb 2023 14:15:07 +0000
Message-ID: <211809.r1283010817@nixpkgs.nixlore.dev>
In-Reply-To: <211809@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#pullrequestreview-1283010817
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi John!

I've had a look and have some requests:
- The commit message should indicate the version change of the main package, for instance `sqitch: 1.1.0 -> 1.3.1` or `perlPackages.AppSqitch: 1.1.0 -> 1.3.1`
- Can you add Template-Toolkit support for `sqitchPg` in a separate commit? I'd suggest using `templateToolkitSupport` as the option name or something similar to be more consistent with how these are usually named.  
- `version` for `perlPackages.URIdb` seem incorrect
- Using `pname` and `version` in the src.url is not needed, and it will very likely be flattened by future bulk updates. 

Also, are there compatibility issues by not enabling Template-Toolkit support by default for `sqitchMysql` or as a default in `sqitch`? I'm not familiar with the tool.

Thanks again for working on this :-)
