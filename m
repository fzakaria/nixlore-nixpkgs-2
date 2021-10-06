From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM native images unnecessarily reference the GraalVM store path
Date: Wed, 06 Oct 2021 19:57:27 +0000
Message-ID: <140544.c937018038@nixpkgs.nixlore.dev>
In-Reply-To: <140544@nixpkgs.nixlore.dev>
References: <140544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-937018038
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No more like patching the inner workings of `native-image` when/how it passes the library path.

AFAIK, it actually passes the `-H:CLibraryPath=${graalvm11-ce.out}/lib` as a command line somewhere, since I can still see this line on the logs even when I explicitly pass the `-H:CLibraryPath=${graalvm11-ce.lib}/lib` (so the result is kinda like `native-image -H:CLibraryPath=${graalvm11-ce.lib}/lib <more cmd params here> -H:CLibraryPath=${graalvm11-ce.out}/lib`).

However, I don't know if this is hardcoded in a binary or some script, but if we could patch it to be something like `-H:CLibraryPath=${graalvm11-ce.lib}/lib},${graalvm11-ce.out}/lib` (not sure if `,` is the path separator, I am basing on this issue: https://github.com/oracle/graal/issues/957), would be better for sure.
