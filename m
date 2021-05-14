From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ErlangR24: init at 24.0
Date: Fri, 14 May 2021 06:23:55 +0000
Message-ID: <122723.c841038471@nixpkgs.nixlore.dev>
In-Reply-To: <122723@nixpkgs.nixlore.dev>
References: <122723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122723#issuecomment-841038471
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks a lot for testing.

We know that it is something that happens on your computer, which is a darwin x86_64

Just briefly looking at the error, it seems to be some hipe related thing that is not found. Perhaps it has to do with a dependency that is missing on your machine. Did you override any of the default options of the generic builder?
(I also have darwin x86_64 and haven't made any override).
What is weird to me, is that if I try to build now, nix will find the binary cache build for darwin and use that. It seems to me that you must have something different than the default options otherwise nix would try to fetch from the binary cache.

Another thing to test, would be trying without hipe. Could you disable hipe ? (or remove line 84 of generic builder if it
s easier for you).
