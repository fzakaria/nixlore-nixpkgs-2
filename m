From: "sneedcat" <sneedcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problem building alacritty
Date: Wed, 05 Jan 2022 10:23:55 +0000
Message-ID: <153304.c1005559485@nixpkgs.nixlore.dev>
In-Reply-To: <153304@nixpkgs.nixlore.dev>
References: <153304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153304#issuecomment-1005559485
X-GitHub-Login: sneedcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far, the main takeaway from my investigation in [rust-lang/rust#91671](https://github.com/rust-lang/rust/issues/91671) is that the thing that 1.57.0 did that injected this problem is that it started passing along the LTO (link-time optimzation) flags down into rustdoc generated code. We did not use to do this. But now that we have started, it has started exposing LTO-related issues that were masked before.
> 
> I would be curious to know if your problem here is indeed LTO-related. Do you know if link-time optimization is enabled in this alacritty build?

I checked the v0.9.0 branch of alacritty and it is built with lto for release. If you `cargo test` alacritty without LTO in release, the tests don't fail, so the bug is related to LTO on aarch64.
