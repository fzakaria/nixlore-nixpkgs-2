From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `inputDerivation`: support `structuredAttrs`
Date: Thu, 23 Feb 2023 19:44:40 +0000
Message-ID: <215173.c1442332999@nixpkgs.nixlore.dev>
In-Reply-To: <215173@nixpkgs.nixlore.dev>
References: <215173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215173#issuecomment-1442332999
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[re](https://github.com/NixOS/nixpkgs/pull/215168#issuecomment-1424717081) @infinisil

> I'm actually not sure what use cases `inputDerivation` has now that [`mkShell` is buildable](https://github.com/NixOS/nixpkgs/pull/153194). They are using essentially the same approach though, it would be good to keep them in sync somehow

There's a performance cost associated with largely unused attributes like this one, so without a reason for this to be an attribute, I think it's better to remove it.

Alternatively, we could replace it by a `devShell` attribute, which unlike this one has a reason to be a derivation attribute, which is to allow customization of `nix` behavior via `passthru`. See

 - https://github.com/NixOS/nixpkgs/pull/206728

The difference is that the customization of `devShell` can only be achieved by tying it to the derivation, but the user experience is otherwise quite similar.
