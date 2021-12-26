From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: remove error for invalid node names
Date: Sun, 26 Dec 2021 18:51:45 +0000
Message-ID: <151470.c1001227228@nixpkgs.nixlore.dev>
In-Reply-To: <151470@nixpkgs.nixlore.dev>
References: <151470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151470#issuecomment-1001227228
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICS, for e.g. `nodes.foo-bar` you have an entry `foo-bar` in `globals()`, but you cannot reference it as documented since it'd be a subtraction of two (most likely undefined) variables in Python (I may have missed something, so please correct me if I'm wrong. Also, in that case the statements below may become outdated).
> 
> The thing is, I actually like the "DSL" of `hostname.action()` in our VM-tests, so I wouldn't really call it "bad design" and I think that certain naming restrictions are an OK trade-off. If we remove this check, it'll IMHO lead to confusion because you'd now be able to define a VM inside a test that you cannot reference in the test-script as documented. In fact, that was the original intent I had behind #46806

Should we move towards something like a dictionary `nodes["hostname"]`?
