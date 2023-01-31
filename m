From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [22.11] rustc: 1.64.0 -> 1.66.1
Date: Tue, 31 Jan 2023 03:19:12 +0000
Message-ID: <213287.c1409688007@nixpkgs.nixlore.dev>
In-Reply-To: <213287@nixpkgs.nixlore.dev>
References: <213287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213287#issuecomment-1409688007
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I talked to @winterqt about this, and both of us think that the fix should be backported if we can make sure that no regressions happen within nixpkgs, since people do use cargo outside and might be affected by the CVE.

Another possibility I thought about was defaulting `buildRustPackage` and `buildRustCrate` (or just `rustPlatform`?) to 1.64.0, and make 1.66.1 the default rust. This way we can make sure that no regressions (no rebuilds as well) happen in nixpkgs if we change all uses of cargo and rustc to 1.64.0. Though, I am worried that it might be confusing and hard to debug for users since top-level rust and `buildRustPackage` would have different versions.

Do you have any suggestions how we might fix the vulnerability other than this and applying the patches? Or can you think of an easier way to apply the patches other than the method mentioned in https://github.com/NixOS/nixpkgs/pull/210139#issuecomment-1382658355? Perhaps it's better to apply the patches instead to avoid the potential regressions, even if the solution is ugly?
