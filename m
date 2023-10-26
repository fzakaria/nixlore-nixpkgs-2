From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Thu, 26 Oct 2023 14:23:38 +0000
Message-ID: <242666.c1781236320@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1781236320
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m adding `overrideSDK` as a stdenv adapter as another way of changing the SDK version used to build a package.

[stdenvAdapters: add overrideSDK](https://github.com/NixOS/nixpkgs/pull/263598/commits/9834a562304048b3ce845d68c61a1c2024e046be)

I ended up having to do *something* because curl needs to export the frameworks it links, and too many things (like Nix) link against `libcurl.4.dylib` to force them to manually propagate the required frameworks, and ignoring the breakage was unlikely to be okay due to the visibility of curl and its history of Darwin difficulties (compared to libGLU).

The `overrideSDK` adapter is based on the things discussed here. It uses the same approach as the SDK-specific stdenv to override the stdenv, but it *also* modifies the derivation’s build inputs to use the frameworks from the requested SDK. This modification also extends to any propagated build inputs (allowing packages to use a different SDK and curl).

Packages that want to use the adapter should just use the unversioned SDK frameworks. Once there are more SDKs with newer frameworks not in the base SDK, we can start to figure out just how to handle that situation. In theory, if you use a newer SDK’s frameworks, it should also replace those with the requested one, but it might be confusing to use both the adapter and an SDK-specific framework attribute.

I also wanted to thank everyone who participated in this discussion since it helped inform the approach taken in #263598.
