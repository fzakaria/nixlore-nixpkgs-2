From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM native images unnecessarily reference the GraalVM store path
Date: Wed, 06 Oct 2021 20:10:37 +0000
Message-ID: <140544.c937040862@nixpkgs.nixlore.dev>
In-Reply-To: <140544@nixpkgs.nixlore.dev>
References: <140544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-937040862
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do a `grep -aie "CLibraryPath" -r .` inside GraalVM derivation, didn't returned anything too conclusive. There is this file (`./languages/nfi/native-image.properties`) that sets `-H:CLibraryPath`, however  that seems to only affect compilation with `NativeFunctionInterface`.

There is also some other `native-image.properties` files that could be patched to include the `-H:CLibraryPath`, but this would be a shoot in the dark.

I think the easiest way would be to wrap the binary like I said before, but I am still not sure if this is a good idea.
