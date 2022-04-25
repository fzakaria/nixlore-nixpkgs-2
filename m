From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.collections-extended: add missing input
Date: Mon, 25 Apr 2022 10:22:09 +0000
Message-ID: <170234.c1108380277@nixpkgs.nixlore.dev>
In-Reply-To: <170234@nixpkgs.nixlore.dev>
References: <170234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170234#issuecomment-1108380277
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like collections-extended upstream added the hypothesis dependency in 2.0.2 
(https://github.com/mlenzen/collections-extended/commit/44bcf8ec066d5ba6b1451bfb828d2b5687367fb9) and nixpkgs updated from 2.0.0 to 2.0.2 in 2084747e898755df99eabae32f8b2ea7182c5575 (direct to master, no PR, afaict) but that revision didn't update the test dependencies so the package broke there.

Anyhow, the dependency change here seems correct and I can confirm it fixes the build for me.

I don't know the "poetry" tool so I have a little trouble making sense of the package's packaging metadata.  It does mention hypothesis in a couple places - but it also mentions a lot of other dependencies that we're not supplying.  Maybe those are mistakes in the package metadata, I don't know.

Thanks @fabaff
