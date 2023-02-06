From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Mon, 06 Feb 2023 22:01:57 +0000
Message-ID: <211809.c1419835420@nixpkgs.nixlore.dev>
In-Reply-To: <211809@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#issuecomment-1419835420
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi John!
> 
> I've had a look and have some requests:
> 
> * The commit message should indicate the version change of the main package, for instance `sqitch: 1.1.0 -> 1.3.1` or `perlPackages.AppSqitch: 1.1.0 -> 1.3.1`

I understand. I apologize. I've amended in 68727f09eefc5c056370c644350e46b5c68e393b .

> * Can you add Template-Toolkit support for `sqitchPg` in a separate commit? I'd suggest using `templateToolkitSupport` as the option name or something similar to be more consistent with how these are usually named.

Definitely. Thanks for the recommended attribute name. I've tried to implement this in fa641db2301e3a4b748d1fdd9a46bfb56b70731a. Please let me know if you'd like any changes.

> * `version` for `perlPackages.URIdb` seem incorrect

I have no idea why I made that change. I've reverted. Thanks for the heads-up.

> * Using `pname` and `version` in the src.url is not needed, and it will very likely be flattened by future bulk updates.

Okay. I've reverted this.

> Also, are there compatibility issues by not enabling Template-Toolkit support by default for `sqitchMysql` or as a default in `sqitch`? I'm not familiar with the tool.

I don't know of any compatibility issues with `sqitchMyqsl`. But, this template feature is explicitly opt-in, so it shouldn't have been `true` in the `sqitchPg` case. I've removed that override  - sorry about that. It leaked from my local (development) `nixpkgs`.

> 
> Thanks again for working on this :-)

Thanks for your patience and support!
