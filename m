From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopenssl: mark broken on aarch64-darwin
Date: Wed, 11 May 2022 09:14:04 +0000
Message-ID: <172397.c1123409120@nixpkgs.nixlore.dev>
In-Reply-To: <172397@nixpkgs.nixlore.dev>
References: <172397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172397#issuecomment-1123409120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't have to use callbacks in pyopenssl.

There is no reasonable way we can figure out which packages uses callbacks and which not and this could change with every update. Keeping maintainers busy with marking downstream packages broken which happen to use callbacks is also not a great solution or maintainable. Since I am the maintainer I'd rather mark pyopenssl broken on aarch64-darwin because it is not fully working or has proper upstream support. If we find a good solution I am more than happy to add a workaround but I don't have the darwin knowledge or time to find one especially if most likely code changes are required.

> were working perfectly fine.

I am not fully sure on this one. It could also be that we ignored problematic tests on darwin in other packages which actually where caused by pyopenssl. 


> 1703 were removed in the latest evaluation:

762 of them are duplicates between python39 and python310, so only 941 got removed.
