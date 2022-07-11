From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] Unbreak conan (upgrade pyjwt, conan)
Date: Mon, 11 Jul 2022 09:48:48 +0000
Message-ID: <178579.c1180189493@nixpkgs.nixlore.dev>
In-Reply-To: <178579@nixpkgs.nixlore.dev>
References: <178579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178579#issuecomment-1180189493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way `six` is propagated on `release-22.05` is 
 - flickrapi → requests-oauthlib → **pyjwt → ecdsa → six**
 - homeconnect → requests-oauthlib → **pyjwt → ecdsa → six**
 - globus-sdk → **pyjwt → ecdsa → six**

And sure enough … ecdsa still propagates `six` on `staging-next-22.05`, but it was removed from `pyjwt`, so that broke that chain.
