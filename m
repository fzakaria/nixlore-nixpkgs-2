From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM native images unnecessarily reference the GraalVM store path
Date: Tue, 05 Oct 2021 18:30:12 +0000
Message-ID: <140544.c934661436@nixpkgs.nixlore.dev>
In-Reply-To: <140544@nixpkgs.nixlore.dev>
References: <140544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-934661436
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or can we patch it to look in the right location? I presume it uses `../lib/` by default?

You mean the patch the resulting binary? I don't think this is a good idea considering that we have `-H:CLibraryPath`.

Or you mean `native-image`? I don't know if patching the binary would be a good idea neither. On this case I would prefer to `wrapProgram` and add the the `-H:CLibraryPath=${graalvm11-ce.lib}/lib`.
