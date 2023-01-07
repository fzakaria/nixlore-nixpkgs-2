From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Sat, 07 Jan 2023 23:35:08 +0000
Message-ID: <208812.c1374653826@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1374653826
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that would do it.  `Int64` has a `typeSize` of `2` (as opposed to `Int32` having a `typeSize` of `1`):

https://github.com/ghcjs/ghcjs/blob/e4cd4232a31f6371c761acd93853702f4c7ca74c/src/Gen2/ClosureInfo.hs#L225

https://github.com/ghcjs/ghcjs/blob/e4cd4232a31f6371c761acd93853702f4c7ca74c/src/Gen2/ClosureInfo.hs#L143

… which triggers the fallback case because `length tgt == 2`:

https://github.com/ghcjs/ghcjs/blob/b7711fbca7c3f43a61f1dba526e6f2a2656ef44c/src/Gen2/Generator.hs#L2190
