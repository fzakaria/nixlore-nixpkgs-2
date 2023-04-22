From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simpler, saner cross-compilation
Date: Sat, 22 Apr 2023 03:54:42 +0000
Message-ID: <227327.c1518498062@nixpkgs.nixlore.dev>
In-Reply-To: <227327@nixpkgs.nixlore.dev>
References: <227327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227327#issuecomment-1518498062
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're following the autoconf definitions

Yeah, autoconf made some less-than-ideal choices there (mainly "host") but we are sort of stuck with them.  Trying to change the terminology creates even more confusion (cough llvm cough).

I do think that nixpkgs makes the situation a bit worse by saying that non-code-emitting packages (like `bash`) have a `targetPlatform`.  This is why I propose to set `targetPlatform=null` for packages that don't emit code (i.e. most packages).  Getting an error about `targetPlatform` being `null` should help correct a lot of `host`/`target` mixups and help people learn the standard terminology more quickly.
