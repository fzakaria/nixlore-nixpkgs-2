From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow options in `_module.args`
Date: Thu, 02 Jun 2022 21:02:24 +0000
Message-ID: <175976.c1145338552@nixpkgs.nixlore.dev>
In-Reply-To: <175976@nixpkgs.nixlore.dev>
References: <175976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175976#issuecomment-1145338552
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg-eval:

```
nix-env failed:
error: stack overflow (possible infinite recursion)
```

-------------

Well, it seems we have a strictness problem. It doesn't rear its head in the module system test suite, but clearly we can't "just" do this. The workaround is:

> define non-_module.args options that merge, and assign them to _module.args only once.
