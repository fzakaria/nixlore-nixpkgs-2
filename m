From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Wed, 29 Mar 2023 04:09:16 +0000
Message-ID: <222717.c1487918017@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1487918017
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I follow. By 'override-based approach', do you mean the `callPackage` solution we have now? Both 10.12 and 11.0 SDKs already use `pbzx`? Isn't a 11.0 stdenv undesirable at this point, or is the plan to bootstrap a 10.12 SDK with a 11.0-based bootstrap tools?

I’m referring to the `callPackage` solution we have now. It relies on being able to override `cc`, which just happens to work for clang. While working on #180931, I explored bootstrapping the stdenv at @toonn’s suggestion. The direction it was going was to have a private 11.0 `pkgs` that the `callPackage` could selectively reference.

The `callPackage` approach doesn’t compose very well. I’ve been looking at using the 11.0 SDK to build Wine, but it’s going to be pretty messy. I think Qt 5 is another example of a package that’s too complex to build with just the override. It would be much easier if one could just reference the 11.0 SDK `pkgs` directly.

I have a proof of concept working. It builds Wine just by referencing `<11.0 pkgs>.wine64Packages.wine`. It’s a bit hacky though and requires the updated bootstrap-tools. From what I understand, while the PR was merged to add `pbzx` and `tbd` to x86_64-darwin, the bootstrap tools archive hasn’t been updated. Using a bootstrapped 11.0 SDK `stdenv` on x86_64-darwin has the same requirements as aarch64-darwin, so it needs the same tools.

As far as whether it’s desirable to build an 11.0 `stdenv` and expose a `pkgs`, I don’t know. I think it’s a conversation worth having (though maybe not in this issue). From the perspective of MoltenVK, it’s going to increasingly make use of features introduced in Metal 3, which requires the 13.0 SDK. It can gracefully fall back on older systems, but it can’t use newer features without using the newer SDK.

Hopefully that helps clarify. If not, please let me know.
