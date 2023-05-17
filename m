From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsBuildBuild.pkgsi686Linux in pkgsCross is build for cross platform
Date: Wed, 17 May 2023 12:14:01 +0000
Message-ID: <212494.c1551284000@nixpkgs.nixlore.dev>
In-Reply-To: <212494@nixpkgs.nixlore.dev>
References: <212494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212494#issuecomment-1551284000
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 I think the core issue is that we can't set a target platform. We can only set `localSystem` and `crossSystem`. The neighbor package set like the ones discussed here sometimes requires a custom target platform that can't be directly archived through the standard nixpkgs set evaluation. It might be possible to evaluate it with the correct `crossPlatform` but then take `buildPackages` of that set instead. Honestly, I am not experienced enough to fix this right now, that is also why I am writing this here and not fixing it.
