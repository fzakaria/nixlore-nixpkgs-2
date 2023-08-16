From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Wed, 16 Aug 2023 16:57:40 +0000
Message-ID: <247475.c1680959379@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1680959379
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a home manager user and I quite like it, I don't mind waiting a bit to not break it but it is an external project, I don't see how it can block updating nix here for weeks. In theory nix cuts a tag every six weeks or so and not keeping up with nix versions could come with it's own set of problems.

Thank you for that, but Home-Manager is not the only external project here… So blocking Nix updates here for weeks is not only about giving Home-Manager the time needed to fix everything, it is to give time to all stakeholders, including the ones who are not mentioned in this PR, to pick Nix 2.17, verify that for example known regressions of the previous releases, are also retested over this version, etc.

Basically, the thing is that we need a "Nix stable upgrade" checklist in nixpkgs. Not keeping up with Nix versions should not be a problem because Nixpkgs is supposed to work with Nix ≥ 2.3, so…

And just to be clear: I am not opposed to bump the `nixVersions.unstable` and have people test it and do things, etc. I am just opposed to `nixVersions.stable` moving too fast without all the testing because people depending on the "stable contract" can have very broken Nix and as of recently, we didn't have easy ways for beginners to repair NixOS installations, makes all of this very unfriendly to everyone. Waiting has the advantage of riding on the fact that we have all the experience and people who went through this process to ensure that the current stable version is indeed stable and usable to a certain extent.
