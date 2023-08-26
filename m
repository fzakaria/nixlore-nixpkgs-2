From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib/modules: how can we find the line number of the declaration of an option
Date: Sat, 26 Aug 2023 14:12:16 +0000
Message-ID: <251556.c1694349901@nixpkgs.nixlore.dev>
In-Reply-To: <251556@nixpkgs.nixlore.dev>
References: <251556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251556#issuecomment-1694349901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might be able to take advantage of `builtins.getUnsafeAttrPos` on the right attributes within `options`, or perhaps even the `mkOption` parameters such as `type` or `description`.
That could give a more accurate position including a line number.
The current solution attaches a file name to the whole module, which is more predictable than `getUnsafeAttrPos`, but also less valuable, and unreliable in its own way: no file info at all for modules that aren't imported by file. The current solution also doesn't understand `import`, although using `import` is questionable anyway.
