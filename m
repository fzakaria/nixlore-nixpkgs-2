From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eigen: Header files should be in $out/include not $out/include/eigen3
Date: Mon, 07 Aug 2023 21:12:57 +0000
Message-ID: <241517.c1668584098@nixpkgs.nixlore.dev>
In-Reply-To: <241517@nixpkgs.nixlore.dev>
References: <241517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241517#issuecomment-1668584098
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You make a good point. However, the subdir in this case is purely to segregate the library's headers from other headers, and I don't think that serves any purpose in a nix setting. The only time it would matter is if a package wanted to be able to build against two dependencies and there was a clash of header names. Even then, the situation couldn't be solved using `pkg-config` alone.

I can see, however, that `pkg-config --cflags` might still be needed for other reasons, such as setting macro values, and trying to undo the `-I` option while leaving the others would be messy. So I agree that "never needing to get compiler flags from `pkg-config`" isn't something we should aim for.

The setup hook approach sounds nice, but I assume it would a very pervasive change.
