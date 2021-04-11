From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-modules/cartopy: globe tests fail
Date: Sun, 11 Apr 2021 19:36:40 +0000
Message-ID: <118449.c817360824@nixpkgs.nixlore.dev>
In-Reply-To: <118449@nixpkgs.nixlore.dev>
References: <118449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118449#issuecomment-817360824
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those tests fail because `numpy` adds some new `warnings`. Those tests actually count the warning during certain operations, and the new `numpy` warnings mess with the count.

I have a PR that disables those tests (#119168) for the time being. I have also reported the issue upstream.
