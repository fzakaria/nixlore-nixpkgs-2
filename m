From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Tue, 04 Apr 2023 13:31:06 +0000
Message-ID: <208812.c1495982352@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1495982352
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I don't think emscripten is going to revert time_t to 32bit any time soon… I think it should be easy to patch ghcjs given that we can get ahold of someone that understands the ghcjs ffi syntax and knows how to adjust this.

I was hoping that @dfordivam / @obsidian-systems-maintenance could look into it, since they reintroduced ghcjs and provided the additional patches we are using. Since they use NixOS stable channels, maybe they have a renewed interest in fixing this.

Personally I'm fine with just having ghcjs be broken on release. If it has downstream users, they will eventually get to fixing it and we can backport that. For nixpkgs ghcjs is a leaf package, so no big deal.
