From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnvJitLink.so.12` for `libcusparse`
Date: Wed, 21 Feb 2024 07:56:24 +0000
Message-ID: <245519.c1956077108@nixpkgs.nixlore.dev>
In-Reply-To: <245519@nixpkgs.nixlore.dev>
References: <245519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245519#issuecomment-1956077108
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herberteuler https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F1lb2mkqzkqphvxz2pidgk9ds3l778azi-libcusparse-12.1.2.141.drv/log?via-job=4a656720-547f-4d45-bdb9-e8ff8755db7a looks like a successful build for `cudaPackages_12.libcusparse`. Can you confirm whether the issue persists? I lost the track of this

> I'm trying to install pytorch with poetry2nix. And it seems that it is not using cudaPackages.libcusparse in nixpkg.
> Is it possible to solve this problem for the poetr2nix version cusparse?

I think the proper solution is to add (by default) overrides to `poetry2nix` to rewrite all of the references to pypi cuda wheels with references to nixpkgs' `cudaPackages` which are already being patchelfed correctly more often than not.

The reason the poetry2nix-generated derivation's autoPatchelf "cannot resolve libnvjitlink" is because it has to be added to `buildInputs` for `autoPatchelf` to detect it.
