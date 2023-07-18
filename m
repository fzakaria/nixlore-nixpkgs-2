From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.extensions.sharedLibrary: do not `throw`
Date: Tue, 18 Jul 2023 06:24:27 +0000
Message-ID: <244118.c1639575805@nixpkgs.nixlore.dev>
In-Reply-To: <244118@nixpkgs.nixlore.dev>
References: <244118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244118#issuecomment-1639575805
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is not to provide the attribute at all with a fancy computed assignment:

```
nix-repl> { ${if false then "attr" else null} = 42; }
{ }

nix-repl> { ${if true then "attr" else null} = 42; }
{ attr = 42; }
```

That way error messages attempting to use irrelevant attribute might be slightly clearer. But I did not test it. Might break more than it fixes.
