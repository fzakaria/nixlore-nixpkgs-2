From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling nixos -> darwin gives infinite recursion error
Date: Wed, 14 Apr 2021 01:20:09 +0000
Message-ID: <107241.c819153414@nixpkgs.nixlore.dev>
In-Reply-To: <107241@nixpkgs.nixlore.dev>
References: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241#issuecomment-819153414
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I reading the trace correctly that `stdenv-linux` (presumably some stage of the bootstrap process, though `buildPackages.stdenv`, which is also called `stdenv-linux`, builds fine) is depending, via `defaultNativeBuildInputs`, on `x86_64-darwin-clang-wrapper-7.1.0`? I would assume the darwin clang wrapper would only be needed by the darwin stdenv. 

Also, why are things that are building for darwin using `stdenv-linux` for their stdenv?
