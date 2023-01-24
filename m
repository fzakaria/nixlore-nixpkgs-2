From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoModule`: Binaries are not stripped by default. Proposal to add `-s -w` ldflags by default
Date: Tue, 24 Jan 2023 14:54:51 +0000
Message-ID: <177698.c1402079273@nixpkgs.nixlore.dev>
In-Reply-To: <177698@nixpkgs.nixlore.dev>
References: <177698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1402079273
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem like we have a way of doing this consistently with strip. Guess that bring us back to where we started, setting `defaultLdflags` even though it will only work for packages using the default `buildPhase`.

fwiw, that's what we do in OpenBSD land: https://github.com/openbsd/ports/blob/master/lang/go/go.port.mk#L111

Maybe we can create an example `buildPhase` in the docs or something that will encourage the usage of `defaultLdflags` with other flags appended/prepended?
