From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Tue, 22 Mar 2022 11:42:37 +0000
Message-ID: <156533.c1075074004@nixpkgs.nixlore.dev>
In-Reply-To: <156533@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#issuecomment-1075074004
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr we can improve laziness by translating bare submodules to option trees rather than the other way around, or we can implement a special "import at prefix" that does only what we need.

Submodules are more than just option trees though, so a "prefixing" operation on modules seems like it'd need quite a lot of code.
A more restricted "import at prefix" feature that only deals with options and configs may be easier to implement, as it doesn't have to translate freeformTypes. Maybe I'm overestimating the complexity of translating all submodule functionality though.
