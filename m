From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 07 Sep 2020 20:17:17 +0000
Message-ID: <97392.c688497759@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#issuecomment-688497759
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be just a library function? It's a useful algorithm, but I doubt that it should be a type like this. It forces the attribute names like `before` and `after` to be generic and not very useful as shown by rycee's request to rename. However, renaming will make this type hard to reuse. Also the type description `DAG of ${t}` is not helpful at all. If you'd replace such a use case by an `attrsOf (submodule  ...  )` and an assertion that calls the library function, it will enforce the same rules and we'll have a much better user experience.
