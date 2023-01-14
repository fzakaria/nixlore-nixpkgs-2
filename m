From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.0 -> 1.66.1
Date: Sat, 14 Jan 2023 04:59:58 +0000
Message-ID: <210139.c1382662252@nixpkgs.nixlore.dev>
In-Reply-To: <210139@nixpkgs.nixlore.dev>
References: <210139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210139#issuecomment-1382662252
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > hook up the dependencies
> 
> any ideas why `cargoPatches` wouldn't work

Because the rustc source archive already contains dependencies (thus `cargoPatches` isn't relevant here); we don't want to blindly inject them into their vendor directory -- it'd be better to filter the dependency tree and use patch entries in the Cargo.toml (which is what the [1.66.0 patches](https://github.com/rust-lang/wg-security-response/blob/415438e12debf2c36a94a317ac1af1e1de1ca4f5/patches/CVE-2022-46176/0005-hook-up-vendored-dependencies-with-the-build-system.patch) do).

> > zero breaking changes
> 
> I don't think that's true, there has been a handful a breakages fixed by @tjni: [NixOS/nixpkgs/pulls (fix rust 1.65)](https://github.com/NixOS/nixpkgs/pulls?q=fix+rust+1.65+sort%3Aupdated-desc) #207451

Ah, right. Good catch.

> but still if we have to do the dependencies wizardry, I would prefer to backport this and the other fixes to 22.11 instead

Agreed, I just don't think it's worth the complexity. 😕
