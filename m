From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fold -> foldr
Date: Mon, 25 Jan 2021 13:23:40 +0000
Message-ID: <110742.c766812867@nixpkgs.nixlore.dev>
In-Reply-To: <110742@nixpkgs.nixlore.dev>
References: <110742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110742#issuecomment-766812867
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so should I go through my changes and make them `foldl'` when the function is associative and the element an identity element? e.g.

```diff
-    fold and true (attrValues (zipAttrsWithNames (attrNames pattern) (n: values:
+    foldr and true (attrValues (zipAttrsWithNames (attrNames pattern) (n: values:
```

might as well be

```diff
-    fold and true (attrValues (zipAttrsWithNames (attrNames pattern) (n: values:
+    foldl' and true (attrValues (zipAttrsWithNames (attrNames pattern) (n: values:
```
