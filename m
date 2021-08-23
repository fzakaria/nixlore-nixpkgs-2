From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Mon, 23 Aug 2021 22:53:47 +0000
Message-ID: <133807.c904187157@nixpkgs.nixlore.dev>
In-Reply-To: <133807@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#issuecomment-904187157
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you suggest to fix this?

You could essentially inline it. Just copy the code that you need from `json` to keep `yaml` working.

This was essentially pre-existing tech debt, but considering that `yaml` diverges more from `json` with this PR, it should be fixed. Sorry to burden you with a problem you didn't create :(

> both can serialize the same data structures

That is correct. The `type` is all about the input, which is ok to reuse. The only problem is `jsonSet //` which isn't even needed anymore.

```diff
-    in jsonSet // {
+    in {
```

I guess I didn't need to go all theoretical for such a small change. I learn :)
