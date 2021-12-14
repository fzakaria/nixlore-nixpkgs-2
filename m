From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: basename of writeFile does not equal passed name
Date: Tue, 14 Dec 2021 17:05:04 +0000
Message-ID: <147769.c993789887@nixpkgs.nixlore.dev>
In-Reply-To: <147769@nixpkgs.nixlore.dev>
References: <147769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147769#issuecomment-993789887
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, on second though, your suggestion will break a lot of my code in production, which looks like
```
let foo = writeText { ... }; in foo // { bar = "bar"; }
```

So you can't change return type from set to string. You can do this, though:

```
let writeTextNew = x: y: { outPath = ... }
```
