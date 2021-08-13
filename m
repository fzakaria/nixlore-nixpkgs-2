From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage: errors from skopeo about --src-tls-verify (difficult to repro)
Date: Fri, 13 Aug 2021 00:55:39 +0000
Message-ID: <133515.c898071917@nixpkgs.nixlore.dev>
In-Reply-To: <133515@nixpkgs.nixlore.dev>
References: <133515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133515#issuecomment-898071917
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I think I have found out what reproduces this issue - not having downloaded the image in your store _and_ in your docker. I'd used `nix-prefetch-docker` to get the SHAs and image tags & whatnot to test with, which warmed the cache and prevented the code path that triggers that error from getting hit.

I think this may just be it, then: Invoking this version of skopeo with the options in dockerTools will raise the error above.
