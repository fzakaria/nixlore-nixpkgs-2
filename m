From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: dont rely on NIX_BUILD_TOP in cargoSetupPostPatchHook
Date: Thu, 15 Sep 2022 20:54:01 +0000
Message-ID: <191251.c1248619039@nixpkgs.nixlore.dev>
In-Reply-To: <191251@nixpkgs.nixlore.dev>
References: <191251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191251#issuecomment-1248619039
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think fixing the two packages in commits before updating the hook is the best way (in this PR).

Done! This shouldn't cause any regressions now. I did opt to to put the commits after the fixes to the hook, so we won't have them fail to build at any point (even if it would be just for a few commits).

I do wonder, why is `cargoDepsCopy` unset in the first place? I don't see any reason using it would cause something problematic, and it looks like it is useful to at least some packages.
