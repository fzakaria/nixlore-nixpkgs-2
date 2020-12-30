From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cling is packaged in a way that makes it slightly inconvenient to work with an external clang
Date: Wed, 30 Dec 2020 21:20:14 +0000
Message-ID: <107970.c752761982@nixpkgs.nixlore.dev>
In-Reply-To: <107970@nixpkgs.nixlore.dev>
References: <107970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107970#issuecomment-752761982
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the contents of `<cling-unwrapped>/include` and `<cling-unwrapped>/lib/clang/5.0.2/include` are different. The former looks like it has more internal/AST-related stuff and the latter more for users of the clang compiler. FWIW I didn't package the includes this way deliberately, that's just the way Cling does it.

You mentioned in the `cling` issue you filed that you want to poke around with the ASTs of some other Clang version...I'm not sure how well that's going to work given that `cling` is compiled against a specific `clang` and has AST details baked in. Maybe you could build against a different `clang`. Although I have a vague memory that Cling needs to be built against Clang/LLVM 5 (not positive though).
