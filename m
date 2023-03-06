From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Mon, 06 Mar 2023 18:34:38 +0000
Message-ID: <218776.c1456734032@nixpkgs.nixlore.dev>
In-Reply-To: <218776@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#issuecomment-1456734032
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could think of corner cases and the behavior we would like there.
For example, an empty attrset doesn't need to evaluate the function.

```
foldlAttrs (throw "function not needed") 123 {}
```

The initial value is not needed when the function is constant. You could define `last` for attrsets this way, inefficiently.

```
lib.foldlAttrs (_acc: _name: v: v) (throw "accumulator not needed") { z = 3; a = 2; }
```

Also the accumulator doesn't have to be an attrset, and the initial value doesn't have to be "empty". The initial value goes first.

```
lib.foldlAttrs (acc: _name: v: acc * 10 + v) 1 { z = 3; a = 2; }
```
