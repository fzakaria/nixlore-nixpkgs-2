From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: run parallel build for 'make' commands
Date: Mon, 09 Jan 2023 08:55:25 +0000
Message-ID: <209659.r1240117414@nixpkgs.nixlore.dev>
In-Reply-To: <209659@nixpkgs.nixlore.dev>
References: <209659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209659#pullrequestreview-1240117414
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building newsboat can take quite some time even on beefy machines, hence this is a welcome change 👏.

@trofi, have you checked whether the same improvements are possible by setting `enableParallelBuilding = true;`?

Unless I'm missing something it seems from the [nixpkgs documentation](https://nixos.org/manual/nixpkgs/stable/#attributes-affecting-build-properties) that it would do more or less the same:

> 6.4.2.1. enableParallelBuilding
>
>If set to true, stdenv will pass specific flags to make and other build tools to enable parallel building with up to build-cores workers.
>
> Unless set to false, some build systems with good support for parallel building including cmake, meson, and qmake will set it to true.
