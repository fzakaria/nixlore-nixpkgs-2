From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Fri, 01 Sep 2023 22:58:55 +0000
Message-ID: <252244.c1703423769@nixpkgs.nixlore.dev>
In-Reply-To: <252244@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1703423769
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it may be gnutls, since it propagates Security.
>
> Proposed patch ( I haven't tested it yet, I'll do it tomorrow )

Built on my machine and it works, thanks! Dumb question: why is it necessary to pass the correct `stdenv` in `inheritedArgs` as well? I noticed that the old libSystem was explicitly pulled in here in the old derivation:
https://github.com/NixOS/nixpkgs/blob/32fead455c484eae433811ee3bbdb6af97aca4c7/pkgs/applications/editors/emacs/generic.nix#L135
... but how? Shouldn't `apple_sdk_11_0.callPackage` from `all-packages.nix` pass in a newer `stdenv`?
