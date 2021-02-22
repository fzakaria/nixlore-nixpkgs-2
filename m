From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: fix tests
Date: Mon, 22 Feb 2021 20:47:55 +0000
Message-ID: <113849.c783664692@nixpkgs.nixlore.dev>
In-Reply-To: <113849@nixpkgs.nixlore.dev>
References: <113849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113849#issuecomment-783664692
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same thing that bites everyone at some point, which is that the `patches` field for `mkDerivation` only works by default in an automagical way if you don't override the default `patchPhase` for the expression. The default `patchPhase` is exactly what applies those patches, but in this expression, it too has been overridden. I've fixed this before for people contributing to my packages, because...

Generally, I've used Nix long enough to just eyeball this immediately when it comes up so it's rarely a problem for me; it was actually a habit of my earliest contributions to use this style, because I did not realize the default `patchPhase` applied patches. I basically fixed the problem enough to just embed the solution in my mind or just use various workarounds.

But my "mind palace" solution is actually wrong. For one, it's clearly non-obvious why your original solution fails to work. Users and Nix developers use the same idiom you just did do all the time. It's common, it's obvious, it's simple, and it should always work, because people *expect it to*.

Second, it's actually *less robust* because of that. For instance, if anyone was to override the vector package (for instance, in an overlay), they might expect to pass a list of `patches`, like your solution does, to the override for a custom build. That won't work because the underlying definition of `vector`, again, changes the default `patchPhase` by default. This leads to similarly weird failures (in fact, most people probably encounter some variation of this at some level, with some package.)

I think a correct and easy solution in this case is just to move the current patch phase into `prePatch`. The default `patchPhase` will then both apply the list of patches (if given, like yours) and also run `prePatch` as well, applying all the fix-ups we already have. And also, patchPhase won't apply those either, so it's really broken in a number of ways.

I'll really have to just stop doing this in my own packages and probably do an audit of them at some point for this flaw...

---

Finally, as one side note, there is an easy way to detect this flaw if you have an eagle's eye. Looking at the **[ofborg build log](https://logs.nix.ci/?key=nixos/nixpkgs.113849&attempt_id=d0811e76-fd80-428c-8100-6a0b99cb0c8e)**, you can see the patch you specified isn't applied. How? Because the default `patchPhase` doesn't *just* say the words `patching sources` like your log, it also tells you *what patch files it applies, if the `patches =` attr is set*. You should actually see a log entry like this instead:

```
patching sources
applying patch /nix/store/3j30cnj00s2amfnpciicwwlnsi746avf-1ff96dc57ea8bff0aad29c107335947f612c21b2.patch
...
```
