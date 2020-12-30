From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cling is packaged in a way that makes it slightly inconvenient to work with an external clang
Date: Wed, 30 Dec 2020 16:51:40 +0000
Message-ID: <107970.c752688057@nixpkgs.nixlore.dev>
In-Reply-To: <107970@nixpkgs.nixlore.dev>
References: <107970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107970#issuecomment-752688057
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite follow what you mean by "putting clang and cling headers in the same directory". They look like two separate `-I` flags to me: https://github.com/codedownio/nixpkgs/blob/8c36b50a23bd4cd806e573c248361b3340d89781/pkgs/development/interpreters/cling/default.nix#L77-L78

You could probably override the clang one.

Note the difference between the `flags` and the `compilerIncludeFlags`. Cling is more particular about the latter flags, it probably won't work well to override those.
