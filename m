From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Thu, 12 Oct 2023 22:25:42 +0000
Message-ID: <259070.c1760455402@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#issuecomment-1760455402
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we have to substitute in to keep them in sync for usage in shells rather than package builds because otherwise those would have no default at all, got it.

I still think we should unconditionally set NIX_HARDENING_ENABLE in stdenv.mkDerivation on top of this change that substitutes in the correct defaults.  
The current situation where it gets set for musl stdenvs or if either of hardeningDisable/hardeningEnable have something in them feels really janky. Is there any benefit we get out of that arrangement?
