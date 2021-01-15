From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Fri, 15 Jan 2021 08:00:16 +0000
Message-ID: <106617.c760720894@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-760720894
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't care about Firefox anymore. Infact I purged it from my systems after the Firefox extensions garbage. Do what you folks feel like being able to support. My thoughts on LTO and GCC are similar to my pipewire concerns. We are deviating from upstream Firefox and might waste time debugging stuff they don't care about. Mozilla only tests LTO or Firefox in general with Clang these days. It should be close enough but keep in mind how critical this package is security wise. If we have all the features but they break on every update they aren't worth the hassle.

On 15 January 2021 04:51:10 CET, Bernardo Meurer <notifications@github.com> wrote:
>> @lovesegfault I do not mind applying that patch but from what I can
>tell (using `nix repl`) both `overrideCC clangStdenv
>llvmPackages.lldClang` and `overrideCC stdenv llvmPackages.lldClang`
>end up pointing to the same `/nix/store/<hash>-stdenv-linux`. The only
>difference is that non-LTO will be built with clangStdenv (I have not
>confirmed if it builds). If that is the intended goal I will go ahead
>apply and test the patch with ltoSupport set to false.
>
>I think ultimately this is @andir's call since he knows this best.
>
>Personally though, I am in favor of just always building FF with clang,
>regardless of LTO being enabled.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-760627582

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
