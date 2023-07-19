From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Wed, 19 Jul 2023 11:07:18 +0000
Message-ID: <232414.c1641882670@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#issuecomment-1641882670
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some changes, please review again.

Now I have extended the audit tmpdir function. I always wondered why this wasn't detected here: https://github.com/NixOS/nixpkgs/blob/3fa49138c9e24841bc68f73e9fb80998d886abab/pkgs/build-support/setup-hooks/audit-tmpdir.sh#L16

That test would break almost all python packages if it weren't because I push the fix here too. 😆 But you can run it if you want, to see how `/build` was slipping into the built packages.

Maybe it's not so problematic after all, I'm not sure. According to https://packaging.python.org/en/latest/specifications/direct-url/, it's just metadata.  🤷🏼‍♂️ But in general I think nothing from /build should land in the drv output.

I fixed a couple of derivations, including Twisted, making use of the new `wheelPname` attribute. Also I added a helpful error message.
