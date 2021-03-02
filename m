From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Tue, 02 Mar 2021 03:05:23 +0000
Message-ID: <114065.c788540760@nixpkgs.nixlore.dev>
In-Reply-To: <114065@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#issuecomment-788540760
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it mixes up clang and ld. I have seen that flag multiple in combination with clang but not ld. Making the package broken on darwin would also be okay for me.

@stigtsp @SuperSandro2000 would a `perlPreHook = lib.optionalString stdenv.isDarwin "export LD=$CC"` also work for `perlPackages.PerlIOLayers`?  I realise the `-mmacosx-version-min=10.12` is meant for the compiler, not linker.
